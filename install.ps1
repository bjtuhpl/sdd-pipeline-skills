# SDD Pipeline Skills 安装脚本 (Windows PowerShell)
# 用法: powershell -ExecutionPolicy Bypass -File install.ps1

$ErrorActionPreference = "Stop"

$sourceDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$targetDir = "$env:USERPROFILE\.agents\skills"

# 检查目标目录
if (-not (Test-Path -LiteralPath $targetDir)) {
    Write-Host "创建目录: $targetDir"
    New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
}

# 复制所有 skill
$skillDirs = @(
    "sdd-pipeline",
    "sdd-requirement-analysis",
    "sdd-design-doc",
    "sdd-task-decomposition",
    "sdd-implementation",
    "sdd-review"
)

foreach ($dir in $skillDirs) {
    $src = Join-Path -Path $sourceDir -ChildPath "skills\$dir"
    $dst = Join-Path -Path $targetDir -ChildPath $dir

    if (-not (Test-Path -LiteralPath $src)) {
        Write-Warning "跳过: $src 不存在"
        continue
    }

    Write-Host "安装: $dir"
    if (Test-Path -LiteralPath $dst) {
        Write-Host "  └─ 目标已存在，覆盖: $dst"
    }
    Copy-Item -LiteralPath $src -Destination $dst -Recurse -Force
}

Write-Host ""
Write-Host "安装完成！"
Write-Host "在 OpenCode 中加载 sdd-pipeline skill 即可使用。"
