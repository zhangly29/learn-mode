param(
    [Parameter(Mandatory = $true)]
    [string]$NodeId,

    [string]$ConversationId = $env:ANTIGRAVITY_CONVERSATION_ID,

    [string]$AppDataDir = $env:ANTIGRAVITY_APP_DATA_DIR,

    [string]$OutDir = "notes"
)

$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)

$repoRoot = Split-Path -Parent $PSScriptRoot
$graphPath = Join-Path $repoRoot "graph.json"
if (-not (Test-Path $graphPath)) {
    throw "Cannot find graph.json at $graphPath"
}

$graph = Get-Content -Path $graphPath -Raw -Encoding UTF8 | ConvertFrom-Json
$node = $graph.nodes | Where-Object { $_.id -eq $NodeId } | Select-Object -First 1
if (-not $node) {
    throw "Node '$NodeId' not found in graph.json"
}
$domain = $graph.domains | Where-Object { $_.id -eq $node.domain } | Select-Object -First 1
$domainName = if ($domain) { $domain.name } else { $node.domain }

if ([string]::IsNullOrWhiteSpace($ConversationId)) {
    throw "ConversationId is empty. Pass -ConversationId or run inside an Antigravity session with ANTIGRAVITY_CONVERSATION_ID set."
}
if ([string]::IsNullOrWhiteSpace($AppDataDir)) {
    $AppDataDir = Join-Path $env:USERPROFILE ".gemini\antigravity-cli"
}

$logsDir = Join-Path (Join-Path (Join-Path $AppDataDir "brain") $ConversationId) ".system_generated\logs"
$fullPath = Join-Path $logsDir "transcript_full.jsonl"
$compactPath = Join-Path $logsDir "transcript.jsonl"
$transcriptPath = if (Test-Path $fullPath) { $fullPath } elseif (Test-Path $compactPath) { $compactPath } else { $null }
if (-not $transcriptPath) {
    throw "Transcript file not found under $logsDir"
}

$safeTitle = ($node.title -replace '[\\/:*?"<>|]+', '-').Trim(' ', '-')
$baseName = "$($node.id)-$safeTitle"

$notesDir = if ([System.IO.Path]::IsPathRooted($OutDir)) { $OutDir } else { Join-Path $repoRoot $OutDir }
if (-not (Test-Path $notesDir)) {
    New-Item -ItemType Directory -Path $notesDir -Force | Out-Null
}
$chatFilePath = Join-Path $notesDir "$baseName-chat.md"

$repoForward = ($repoRoot -replace '\\', '/').TrimEnd('/')
$repoUriPattern = "file:///" + (([regex]::Escape($repoForward)) -replace '/', '[/\\]') + "[/\\]"

function Format-ObsidianBody {
    param([string]$Text)
    $clean = $Text -replace "`r`n", "`n"
    $clean = [regex]::Replace($clean, $repoUriPattern, '../', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
    $clean = [regex]::Replace($clean, '(\n---+\s*)+$', '')
    return $clean.Trim()
}

$entries = New-Object System.Collections.Generic.List[string]
$userTurns = 0
$mentorTurns = 0

Get-Content -Path $transcriptPath -Encoding UTF8 | ForEach-Object {
    $line = $_.Trim()
    if ([string]::IsNullOrEmpty($line)) { return }
    $obj = $line | ConvertFrom-Json

    $timeStr = ""
    if ($null -ne $obj.created_at) {
        try {
            if ($obj.created_at -is [DateTime]) {
                $timeStr = $obj.created_at.ToLocalTime().ToString("HH:mm")
            } elseif ($obj.created_at -is [DateTimeOffset]) {
                $timeStr = $obj.created_at.ToLocalTime().ToString("HH:mm")
            } else {
                $timeStr = ([DateTimeOffset]::Parse($obj.created_at.ToString())).ToLocalTime().ToString("HH:mm")
            }
        } catch {
            $timeStr = ""
        }
    }

    if ($obj.source -eq "USER_EXPLICIT" -and $obj.type -eq "USER_INPUT" -and -not [string]::IsNullOrWhiteSpace($obj.content)) {
        $raw = $obj.content -replace "`r`n", "`n"
        if ($raw -match '(?s)<USER_REQUEST>\s*(.*?)\s*</USER_REQUEST>') {
            $userText = $Matches[1].Trim()
        } else {
            $userText = ($raw -replace '(?s)<ADDITIONAL_METADATA>.*?</ADDITIONAL_METADATA>', '' -replace '(?s)<USER_SETTINGS_CHANGE>.*?</USER_SETTINGS_CHANGE>', '').Trim()
        }
        $userText = Format-ObsidianBody $userText
        if ([string]::IsNullOrWhiteSpace($userText)) { return }

        $userTurns++
        $quotedLines = ($userText -split "`n") | ForEach-Object { "> $_" }
        $header = if ($timeStr) { "> [!question] 学习者 · 第 $userTurns 轮（$timeStr）" } else { "> [!question] 学习者 · 第 $userTurns 轮" }
        $block = @($header) + $quotedLines
        $entries.Add(($block -join "`n"))
    }
    elseif ($obj.source -eq "MODEL" -and $obj.type -eq "PLANNER_RESPONSE" -and -not [string]::IsNullOrWhiteSpace($obj.content)) {
        $mentorText = Format-ObsidianBody $obj.content
        if ([string]::IsNullOrWhiteSpace($mentorText)) { return }

        $mentorTurns++
        $heading = if ($timeStr) { "### 导师 · $timeStr" } else { "### 导师" }
        $entries.Add("$heading`n`n$mentorText`n`n---")
    }
}

$today = (Get-Date).ToString("yyyy-MM-dd")
$escapedTitle = ($node.title -replace '"', '\"')
$escapedDomain = ($domainName -replace '"', '\"')

$sb = [System.Text.StringBuilder]::new()
[void]$sb.AppendLine("---")
[void]$sb.AppendLine("node: $($node.id)")
[void]$sb.AppendLine("title: `"$escapedTitle - 完整对话实录`"")
[void]$sb.AppendLine("domain: `"$escapedDomain`"")
[void]$sb.AppendLine("level: $($node.level)")
[void]$sb.AppendLine("type: chat-log")
[void]$sb.AppendLine("date: $today")
[void]$sb.AppendLine("conversation_id: $ConversationId")
[void]$sb.AppendLine("summary_note: `"[[$baseName]]`"")
[void]$sb.AppendLine("tags:")
[void]$sb.AppendLine("  - java-p7")
[void]$sb.AppendLine("  - $($node.domain)")
[void]$sb.AppendLine("  - chat-log")
[void]$sb.AppendLine("---")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("# $($node.id) · $($node.title)（完整教学对话实录）")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("> [!info] 导读与关联笔记")
[void]$sb.AppendLine("> - **精炼复盘笔记**：[[$baseName|点击跳转到 $($node.id) 结构化笔记]]")
[void]$sb.AppendLine("> - **所属域**：$domainName（当前阶段 ``$($node.level)``） · **导出日期**：$today")
[void]$sb.AppendLine("> - **对话统计**：共 $userTurns 轮提问 / $mentorTurns 次导师回复 · **会话 ID**：``$ConversationId``")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("---")
[void]$sb.AppendLine("")

foreach ($entry in $entries) {
    [void]$sb.AppendLine($entry)
    [void]$sb.AppendLine("")
}

[System.IO.File]::WriteAllText($chatFilePath, $sb.ToString(), [System.Text.UTF8Encoding]::new($false))
Write-Output "Exported clean Obsidian chat log: $chatFilePath"
Write-Output "Summary note expected at: $(Join-Path $notesDir "$baseName.md")"
