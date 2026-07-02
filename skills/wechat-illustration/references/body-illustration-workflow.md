# Body Illustration Workflow

## Step 1: Analyze The Article

Illustrate only where the image helps:

- abstract concept needs visualization
- process or steps need explanation
- contrast needs to be seen
- core point needs reinforcement
- emotional state or metaphor would help memory

Do not add images for:

- code snippets
- simple lists
- already clear descriptions
- decorative filler

Prefer fewer, more important images.

## Step 2: Plan Images

For each image, define:

- insertion point
- image purpose
- core visual metaphor
- scene plan: `space`, `framing`, `action`, `scale`
- filename
- prompt

Use two-digit prefixes for filenames, for example:

```text
01-context-map.png
02-review-workshop.png
```

## Step 3: Generate Or Return Prompts

If generating images:

1. Write detailed prompts.
2. Generate one image at a time.
3. Save to the article assets directory or a dedicated illustration directory.
4. Run the quality gate.
5. Regenerate if the result is off-style or identity-breaking.

If returning prompts only:

1. Return compact prompt blocks.
2. Include scene plan and expected filename.
3. Do not include unrelated article edits.

## Step 4: Insert Images

Only insert Markdown image links if the user asks for article packaging or Markdown placeholders.

Use:

```markdown
![简洁中文描述](assets/01-context-map.png)
```

Leave a blank line before and after each image.

