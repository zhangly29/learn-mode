param(
    [Parameter(Mandatory = $true)]
    [Alias("NodeId")]
    [string]$Id,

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

$targetNode = $null
$targetUnit = $null
foreach ($n in $graph.nodes) {
    if ($n.id -eq $Id) {
        $targetNode = $n
        break
    }
    if ($n.units) {
        $u = $n.units | Where-Object { $_.id -eq $Id } | Select-Object -First 1
        if ($u) {
            $targetNode = $n
            $targetUnit = $u
            break
        }
    }
}

if (-not $targetNode) {
    throw "Node or Unit '$Id' not found in graph.json"
}

$domain = $graph.domains | Where-Object { $_.id -eq $targetNode.domain } | Select-Object -First 1
$domainName = if ($domain) { $domain.name } else { $targetNode.domain }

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

$isUnit = ($null -ne $targetUnit)
$displayId = if ($isUnit) { $targetUnit.id } else { $targetNode.id }
$rawTitle = if ($isUnit) { $targetUnit.title } else { "$($targetNode.title) - 节点贯通" }
$safeTitle = ($rawTitle -replace '[\\/:*?"<>|]+', '-').Trim(' ', '-')
$baseName = "$displayId-$safeTitle"

$notesBaseDir = if ([System.IO.Path]::IsPathRooted($OutDir)) { $OutDir } else { Join-Path $repoRoot $OutDir }
$subFolder = $targetNode.id
$targetDir = Join-Path $notesBaseDir $subFolder
if (-not (Test-Path $targetDir)) {
    New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
}

$chatFilePath = Join-Path $targetDir "$baseName-chat.md"
$noteFilePath = Join-Path $targetDir "$baseName.md"

$relPrefix = if ([System.IO.Path]::IsPathRooted($OutDir)) {
    "../../"
} else {
    $relDir = ($OutDir.Trim('\', '/') + "/" + $subFolder)
    $depth = ($relDir -split '[/\\]').Count
    ("../" * $depth)
}

$repoForward = ($repoRoot -replace '\\', '/').TrimEnd('/')
$repoUriPattern = "file:///" + (([regex]::Escape($repoForward)) -replace '/', '[/\\]') + "[/\\]"

function Format-ObsidianBody {
    param([string]$Text)
    $clean = $Text -replace "`r`n", "`n"
    $clean = [regex]::Replace($clean, $repoUriPattern, $relPrefix, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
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
$escapedTitle = ($rawTitle -replace '"', '\"')
$escapedDomain = ($domainName -replace '"', '\"')

$sb = [System.Text.StringBuilder]::new()
[void]$sb.AppendLine("---")
[void]$sb.AppendLine("id: $displayId")
[void]$sb.AppendLine("parent_node: $($targetNode.id)")
[void]$sb.AppendLine("title: `"$escapedTitle - 完整对话实录`"")
[void]$sb.AppendLine("domain: `"$escapedDomain`"")
[void]$sb.AppendLine("level: $($targetNode.level)")
[void]$sb.AppendLine("type: chat-log")
[void]$sb.AppendLine("date: $today")
[void]$sb.AppendLine("conversation_id: $ConversationId")
[void]$sb.AppendLine("summary_note: `"[[$baseName]]`"")
[void]$sb.AppendLine("tags:")
[void]$sb.AppendLine("  - java-p7")
[void]$sb.AppendLine("  - $($targetNode.domain)")
[void]$sb.AppendLine("  - chat-log")
[void]$sb.AppendLine("---")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("# $displayId · $rawTitle（完整教学对话实录）")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("> [!info] 导读与关联笔记")
[void]$sb.AppendLine("> - **精炼复盘笔记**：[[$baseName|点击跳转到 $displayId 结构化笔记]]")
if ($isUnit -and $targetUnit.visualFile) {
    [void]$sb.AppendLine("> - **交互可视化图解**：[$($targetUnit.visualFile)]($relPrefix$($targetUnit.visualFile))")
}
if ($isUnit -and $targetUnit.labFile) {
    [void]$sb.AppendLine("> - **IDEA 实验代码**：[$($targetUnit.labFile)]($relPrefix$($targetUnit.labFile))")
}
[void]$sb.AppendLine("> - **所属域**：$domainName（阶段 ``$($targetNode.level)``） · **导出日期**：$today")
[void]$sb.AppendLine("> - **对话统计**：共 $userTurns 轮提问 / $mentorTurns 次导师回复 · **会话 ID**：``$ConversationId``")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("---")
[void]$sb.AppendLine("")

foreach ($entry in $entries) {
    [void]$sb.AppendLine($entry)
    [void]$sb.AppendLine("")
}

[System.IO.File]::WriteAllText($chatFilePath, $sb.ToString(), [System.Text.UTF8Encoding]::new($false))

$relChatPath = "notes/$subFolder/$baseName-chat.md"
$relNotePath = "notes/$subFolder/$baseName.md"
Write-Output "BASE_NAME=$baseName"
Write-Output "REL_CHAT_FILE=$relChatPath"
Write-Output "REL_NOTE_FILE=$relNotePath"
Write-Output "ABS_CHAT_FILE=$chatFilePath"
Write-Output "ABS_NOTE_FILE=$noteFilePath"
