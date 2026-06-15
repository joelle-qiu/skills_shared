<#
.SYNOPSIS
  一键将 UED Agent 资源安装到 Cursor 默认目录（Windows）

.DESCRIPTION
  - 复制 agents\ued-expert.md -> %USERPROFILE%\.cursor\agents\
  - 复制 skills\<每个子目录>   -> %USERPROFILE%\.cursor\skills\
  - 可选: -KnowledgeTarget 指向你的项目根目录，会将 knowledge 复制到 <项目>\knowledge\

.EXAMPLE
  .\scripts\install-to-cursor.ps1
  .\scripts\install-to-cursor.ps1 -DryRun
  .\scripts\install-to-cursor.ps1 -KnowledgeTarget "D:\work\my-app"

.NOTES
  作者: zhi.qu
#>

param(
  [string] $KnowledgeTarget = "",
  [switch] $DryRun
)

$ErrorActionPreference = "Stop"

$RepoRoot = Resolve-Path (Join-Path $PSScriptRoot "..") | Select-Object -ExpandProperty Path
$CursorAgents = Join-Path $env:USERPROFILE ".cursor\agents"
$CursorSkills = Join-Path $env:USERPROFILE ".cursor\skills"

$AgentSrc = Join-Path $RepoRoot "agents\ued-expert.md"
if (-not (Test-Path -LiteralPath $AgentSrc)) {
  Write-Error "未找到: $AgentSrc"
}

Write-Host "仓库根目录: $RepoRoot"
Write-Host "目标 agents: $CursorAgents"
Write-Host "目标 skills: $CursorSkills"

function Invoke-Step([string]$Description, [scriptblock]$Action) {
  if ($DryRun) {
    Write-Host "[dry-run] $Description"
  } else {
    Write-Host $Description
    & $Action
  }
}

Invoke-Step "创建目录: agents, skills" {
  New-Item -ItemType Directory -Force -Path $CursorAgents | Out-Null
  New-Item -ItemType Directory -Force -Path $CursorSkills | Out-Null
}

Invoke-Step "复制 ued-expert.md" {
  Copy-Item -Force -Path $AgentSrc -Destination (Join-Path $CursorAgents "ued-expert.md")
}

$skillsRoot = Join-Path $RepoRoot "skills"
Get-ChildItem -LiteralPath $skillsRoot -Directory | ForEach-Object {
  $name = $_.Name
  $dest = Join-Path $CursorSkills $name
  Invoke-Step "安装技能: $name" {
    if (Test-Path -LiteralPath $dest) {
      Remove-Item -LiteralPath $dest -Recurse -Force
    }
    Copy-Item -LiteralPath $_.FullName -Destination $dest -Recurse -Force
  }
}

if ($KnowledgeTarget -ne "") {
  if (-not (Test-Path -LiteralPath $KnowledgeTarget -PathType Container)) {
    Write-Error "知识库目标目录不存在: $KnowledgeTarget"
  }
  $dest = Join-Path $KnowledgeTarget "knowledge"
  $knowledgeRoot = Join-Path $RepoRoot "knowledge"
  Invoke-Step "复制 knowledge -> $dest" {
    if (Test-Path -LiteralPath $dest) {
      Remove-Item -LiteralPath $dest -Recurse -Force
    }
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    Get-ChildItem -LiteralPath $knowledgeRoot -Force | ForEach-Object {
      Copy-Item -LiteralPath $_.FullName -Destination $dest -Recurse -Force
    }
  }
}

Write-Host "完成。请重启 Cursor 或新开窗口以使 agents/skills 生效。"
