# WeChat Official Account Skill Suite

一套用于公众号文章生产的 Codex skills，适合把个人实操、项目复盘、AI 学习笔记整理成可发布文章。

这套 skill 的设计原则是：**写作流程、个人文风、配图视觉分开管理**。主流程只负责调度，细节规则按需加载，避免一个 skill 越写越重。

## 包含的 Skills

| Skill | 职责 | 典型触发 |
| --- | --- | --- |
| `wechat-official-account-writing` | 公众号写作总控：素材整理、大纲、正文、审稿、保存、定稿归档 | “帮我写一篇公众号”“把这些素材整理成文章”“这篇定稿” |
| `wechat-writing-style` | 个人公众号文风：去 AI 味、润色、学习用户终稿修改习惯 | “按我的风格润色”“去 AI 味”“学习这版修改” |
| `wechat-illustration` | 公众号视觉：正文图、封面图、固定角色、shot list、图片验收 | “给这篇文章配图”“生成黑黑图”“做封面图” |

## 推荐目录

把整个 `skills/` 目录复制到你的 Codex skills 目录：

```text
<CODEX_HOME>/skills/
├── wechat-official-account-writing/
├── wechat-writing-style/
└── wechat-illustration/
```

Windows 默认通常是：

```text
C:\Users\<you>\.codex\skills\
```

也可以直接运行：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

## 项目接入

这套 skill 默认通过当前项目的入口文件读取项目规则。建议你的公众号项目里有这些文件：

```text
<PROJECT_ROOT>/
├── AGENTS.md
├── project-memory/
│   ├── MEMORY.md
│   ├── decisions.md
│   └── worklog.md
├── context/
│   ├── CLAUDE.md
│   ├── project-facts.md
│   └── articles/
├── workspace/
│   ├── CLAUDE.md
│   └── articles/
└── drafts/
    ├── CLAUDE.md
    └── articles/
```

如果你的项目没有这套结构，也可以只使用文章写作和文风 skill；保存、归档规则需要按你的项目实际路径调整。

## 默认工作流

写文章时：

```text
素材 / 想法
↓
wechat-official-account-writing
↓
先生成大纲，等待用户确认
↓
按确认后的大纲写正文
↓
内部审稿团队检查
↓
调用 wechat-writing-style 做个人文风和去 AI 味
↓
输出标题 + 可发布正文
```

配图时：

```text
文章正文
↓
wechat-illustration
↓
判断哪里需要图
↓
制定 shot list / scene plan
↓
生成或输出提示词
↓
检查角色、风格、比例、信息密度
↓
保存图片
```

## 重要默认规则

- 默认使用中文。
- 默认只交付标题和可发布正文，不输出冗长过程。
- 公众号完整稿件默认使用 `wechat-writing-style` 去 AI 味，不默认使用通用 humanizer。
- 文章未明确确认定稿前，默认保留在 `workspace/articles/`。
- 用户说“定稿”“不用改了”“已发布”等表达时，才归档到 `context/articles/`。
- 正文配图默认 16:9；封面图默认 `900x383`。
- 配图默认使用“黑黑、发财、富贵”角色组，可按你的项目替换为其他固定角色。

## 自定义方式

优先改 references，不要把所有细节塞回 `SKILL.md`：

- 改写作流程：`skills/wechat-official-account-writing/references/article-workflow.md`
- 改输出规则：`skills/wechat-official-account-writing/references/output-rules.md`
- 改审稿团队：`skills/wechat-official-account-writing/references/review-team.md`
- 改保存归档：`skills/wechat-official-account-writing/references/storage-finalization.md`
- 改个人文风：`skills/wechat-writing-style/references/style-profile.md`
- 改配图角色和视觉：`skills/wechat-illustration/references/visual-identity.md`

## 安全提醒

发布或分享前，检查 skill 中是否包含：

- 本地绝对路径
- 私人资料
- 未公开文章草稿
- 账号、token、API key
- 不适合公开的项目事实

本仓库使用 `<PROJECT_ROOT>`、`<CODEX_HOME>` 等占位符，安装后可按自己的项目路径调整。

