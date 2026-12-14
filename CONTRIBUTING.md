# 协作规范

本文约定 **gameai** 的日常协作流程。目标只有两个：`main` 永远可运行，任何人随时能接手。

## 1. 分支模型

| 分支 | 用途 | 规则 |
| --- | --- | --- |
| `main` | 稳定分支，始终可运行 | 只能通过 PR 合入，禁止直接 push |
| `feat/<简述>` | 新功能 | 从 `main` 切出，例：`feat/level-ai` |
| `fix/<简述>` | 缺陷修复 | 从 `main` 切出，例：`fix/spawn-crash` |
| `chore/<简述>` | 构建、依赖、文档 | 例：`chore/ci-setup` |
| `release/<版本>` | 发布准备 | 例：`release/0.3.0` |

开工前先同步：

```bash
git switch main
git pull --ff-only
git switch -c feat/your-feature
```

## 2. 提交信息

采用 Conventional Commits，一句说清「改了什么」：

```
<type>(<scope>): <subject>
```

- `feat`：新功能
- `fix`：修复
- `docs`：文档
- `refactor`：重构（行为不变）
- `perf`：性能
- `test`：测试
- `build` / `ci`：构建与流水线
- `chore`：杂项

示例：

```
feat(ai): 增加巡逻路径的 A* 寻路
fix(spawn): 修复回合结束后敌人未清理
docs: 补充本地启动步骤
```

## 3. Pull Request

`main` 已启用**强制保护规则**（ruleset `protect-main`），以下由 GitHub 强制执行，绕不过去：

- 禁止直接 push，所有改动必须走 PR
- 禁止 force-push、禁止删除 `main`
- 必须解决全部 review 评论
- 仓库只允许 **squash merge**，且合并后自动删除源分支（保持 `main` 线性）

人工约定部分：

1. PR 目标分支一律为 `main`，标题沿用上面的提交格式（CI 会校验 `PR 标题检查`）。
2. 描述里写清：**做了什么 / 为什么 / 怎么验证**，勾选模板里的自检项。
3. 团队稳定后把 review 门槛提到 **1 人批准**：`Settings → Rules → protect-main → Require a pull request before merging → Required approvals = 1`。
4. 合并前必须：CI 通过、无冲突、本地跑通一次。
5. 单个 PR 尽量小（建议 < 400 行），大改动拆成多个 PR 分步合并。

合并命令（网页点 Squash and merge 等价）：

```bash
gh pr create --base main --fill
gh pr merge --squash --delete-branch
```

## 4. Code Review

- Review 看三件事：正确性、可读性、是否覆盖边界情况。
- 提意见用 `nit:` 前缀标记非阻塞建议，其余视为需要修改。
- 作者对每条评论回复「已改 / 讨论 / 不改并说明原因」，不要静默忽略。

## 5. 冲突处理

```bash
git switch feat/your-feature
git fetch origin
git rebase origin/main
# 解决冲突后：
git add <files>
git rebase --continue
git push --force-with-lease
```

只在**自己的**分支上 rebase + force-push；`main` 上的历史不改写。

## 6. 本地环境

```bash
git clone https://github.com/wycwdmgs-ux/gameai.git
cd gameai
pwsh scripts/setup-hooks.ps1    # Windows
./scripts/setup-hooks.sh        # macOS / Linux（等价于 git config core.hooksPath .githooks）
```

**必须执行一次 `setup-hooks`**，否则下面两个本地钩子不生效：

- `commit-msg`：提交信息不符合 Conventional Commits 直接拒绝提交，不用等 CI
- `pre-push`：直接 push `main` 时本地拦截，省一次远端拒绝的往返

依赖与启动命令随实现补充到 README 的「开发」一节，所有人保持一致，不私自换版本。

## 7. 约定

- 不提交密钥、令牌、`.env`、数据库文件、构建产物（见 `.gitignore`）。
- 大文件（模型、素材）走 Git LFS 或外部存储，附下载脚本。
- 提交身份用 GitHub noreply 邮箱，避免暴露真实邮箱。
