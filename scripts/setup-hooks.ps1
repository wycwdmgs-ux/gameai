# 一键启用仓库自带的 git hooks（每位协作者克隆后跑一次）
$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

git config core.hooksPath .githooks

Write-Host "已设置 core.hooksPath = .githooks"
Write-Host ""
Write-Host "生效的钩子："
Write-Host "  commit-msg  校验 Conventional Commits 格式"
Write-Host "  pre-push    禁止直接 push main"
Write-Host ""
Write-Host "自检："
git config --get core.hooksPath
