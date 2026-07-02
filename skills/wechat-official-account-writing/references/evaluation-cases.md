# Evaluation Cases

Use these cases when changing this skill.

## Should Trigger

- “帮我写一篇公众号文章”
- “把这些素材整理成公众号”
- “先给我一个大纲”
- “这篇文章帮我改一下”
- “这篇定稿”
- “保存到工作区草稿”

## Should Delegate

- “帮我去 AI 味” -> use `wechat-writing-style`
- “按我的公众号风格润色” -> use `wechat-writing-style`
- “给这篇文章配三张图” -> use `wechat-illustration`
- “生成黑黑图” -> use `wechat-illustration`
- “做封面图” -> use `wechat-illustration`

## Should Not Trigger

- “写一封会议邀请邮件”
- “翻译这段英文”
- “给这个 Python 项目做代码审查”

## Checks

- New article stops after outline before full draft.
- Complete article returns title plus Markdown body by default.
- Review report is not shown unless requested.
- Default 去 AI 味 uses `wechat-writing-style`, not a generic humanizer.
- Draft is not archived until explicit finalization.

