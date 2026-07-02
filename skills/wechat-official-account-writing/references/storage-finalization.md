# Storage And Finalization

Use project-specific paths when the user's project defines them. If not, use this default layout.

## Draft State

Current active article:

```text
<PROJECT_ROOT>/workspace/articles/<article-title>/<article-title>.md
<PROJECT_ROOT>/workspace/articles/<article-title>/assets/
```

Inactive or unconfirmed material:

```text
<PROJECT_ROOT>/drafts/articles/<article-title>/<article-title>.md
<PROJECT_ROOT>/drafts/articles/<article-title>/assets/
```

Finalized article:

```text
<PROJECT_ROOT>/context/articles/<article-title>/<article-title>.md
<PROJECT_ROOT>/context/articles/<article-title>/assets/
```

Use the visible article title for folder and Markdown filename. Sanitize only characters that the filesystem cannot use.

## Finalization Trigger

Treat these as finalization confirmation:

- `已定稿`
- `定稿`
- `不用改了`
- `就这样`
- `可以归档`
- `发布版确认`
- `准备发布`
- `已经发布`
- `已发布`
- equivalent wording

Do not auto-archive just because a draft looks publishable.

## Reminder

After generating, revising, or saving an article draft, report current storage state:

```text
当前状态：工作区草稿。你回复“定稿”后，我再归档到 context。
```

When finalization is confirmed, move the article from workspace to context and update project work records if the project has them.

