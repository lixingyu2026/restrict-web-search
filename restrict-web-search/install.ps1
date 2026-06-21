# install.ps1 - Restrict Web Search 一键安装脚本 (Windows)

$SkillName = "restrict-web-search"
$ClaudeSkillsDir = "$env:USERPROFILE\.claude\skills"
$SourceDir = Join-Path $PSScriptRoot $SkillName

# 如果脚本就在 Skill 目录中，SourceDir 就是当前目录
if (-not (Test-Path $SourceDir)) {
    $SourceDir = $PSScriptRoot
}

$TargetDir = Join-Path $ClaudeSkillsDir $SkillName

Write-Host "正在安装 $SkillName ..." -ForegroundColor Cyan

# 创建目标目录
if (-not (Test-Path $ClaudeSkillsDir)) {
    New-Item -ItemType Directory -Path $ClaudeSkillsDir -Force | Out-Null
}

# 复制文件
if (Test-Path $TargetDir) {
    Write-Host "检测到已安装，正在更新..." -ForegroundColor Yellow
}

Copy-Item -Path "$SourceDir\SKILL.md" -Destination "$TargetDir\SKILL.md" -Force

Write-Host "安装完成！请重启 Claude Code 使 Skill 生效。" -ForegroundColor Green
Write-Host "目标位置: $TargetDir" -ForegroundColor Gray
