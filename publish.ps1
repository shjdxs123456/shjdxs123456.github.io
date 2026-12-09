# 一键发布：提交并推送到 GitHub，由 Actions 自动构建
# 用 UTF-8 与 git 交互，避免中文提交说明变成乱码

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$OutputEncoding = [Text.Encoding]::UTF8
Set-Location -LiteralPath $PSScriptRoot

Write-Host "============================================"
Write-Host "  发布到 https://shjdxs123456.github.io/"
Write-Host "============================================"
Write-Host ""

Write-Host "[1/3] 本次改动："
git status --short
if ($LASTEXITCODE -ne 0) { Write-Host "git status 失败，请确认在仓库目录下"; Read-Host "回车退出"; exit 1 }
Write-Host ""

$msg = Read-Host "提交说明（直接回车用默认）"
if ([string]::IsNullOrWhiteSpace($msg)) { $msg = "update " + (Get-Date -Format "yyyy-MM-dd HH:mm") }

git add -A
git commit -m $msg
if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "没有需要发布的改动，已退出。"
    Read-Host "回车关闭"
    exit 0
}

Write-Host ""
Write-Host "[2/3] 推送到 GitHub ..."
# 这条链路经常被重置，失败就自动重试几次
$pushed = $false
foreach ($i in 1..5) {
    Write-Host "  第 $i 次尝试 ..."
    git push
    if ($LASTEXITCODE -eq 0) { $pushed = $true; break }
    if ($i -lt 5) { Write-Host "  连接被重置，8 秒后重试"; Start-Sleep -Seconds 8 }
}
if (-not $pushed) {
    Write-Host ""
    Write-Host "推送失败：5 次都没连上，检查网络或代理后再运行一次。"
    Read-Host "回车关闭"
    exit 1
}

Write-Host ""
Write-Host "[3/3] 完成。GitHub Actions 正在构建，约 1 分钟后刷新："
Write-Host "       https://shjdxs123456.github.io/"
Write-Host "       构建进度：https://github.com/shjdxs123456/shjdxs123456.github.io/actions"
Read-Host "回车关闭"