---
name: wechat-illustration
description: WeChat official account illustration workflow. Use when generating or planning cover images, title images, body illustrations, recurring-character illustrations, 黑黑/发财/富贵 images, image prompts, shot lists, or visual quality checks for 公众号 articles.
---

# WeChat Illustration

## Role

Handle visual planning and illustration generation for WeChat official account articles.

This skill owns:

- body illustrations
- cover/title images
- shot lists
- recurring character consistency
- image prompts
- image quality checks
- image save paths

It does not own article writing or personal prose style. Use `wechat-official-account-writing` for article text and `wechat-writing-style` for prose tone.

## Start

1. Answer in Chinese by default.
2. Read `references/visual-identity.md` for recurring characters and style baseline.
3. Read `references/body-illustration-workflow.md` for body illustrations and shot lists.
4. Read `references/cover-image-rules.md` for title/cover images.
5. Read `references/image-quality-gate.md` before presenting generated image results.

## Defaults

- Body illustration: 16:9 horizontal.
- Cover/title image: `900x383`.
- One image should express one core judgment, process, state, or metaphor.
- Keep props and annotations sparse.
- Use a consistent style within the same article.
- If the user asks for prompts only, do not generate images.
- If image generation is available, save final images and report file paths.

## Scene Plan

Before writing each prompt, define:

- `space`
- `framing`
- `action`
- `scale`

Vary these fields across multiple images in the same article.

