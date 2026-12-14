#!/bin/sh
# 一键启用仓库自带的 git hooks（每位协作者克隆后跑一次）
set -e

cd "$(dirname "$0")/.."
git config core.hooksPath .githooks
chmod +x .githooks/commit-msg .githooks/pre-push 2>/dev/null || true

echo "已设置 core.hooksPath = .githooks"
echo "生效的钩子：commit-msg（提交信息规范）、pre-push（禁止直推 main）"
