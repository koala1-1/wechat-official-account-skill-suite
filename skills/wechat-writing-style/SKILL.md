---
name: wechat-writing-style
description: Personal writing style skill for WeChat official account articles. Use when polishing, humanizing, de-AI-ing, revising tone, learning from final edits, comparing an AI draft with the user's final draft, or updating reusable writing style preferences.
---

# WeChat Writing Style

## Role

Handle personal voice, rhythm, tone, and 去 AI 味 for WeChat official account articles.

This skill owns:

- personal writing style
- tone and rhythm
- title and opening preferences
- AI-flavor reduction
- learning from final user edits

It does not own:

- article storage paths
- finalization state
- image generation
- project memory routing

## Workflow

1. Answer in Chinese by default.
2. Read `references/style-profile.md` before polishing or rewriting.
3. Read `references/revision-learning.md` when the user provides both an AI draft and a final edited draft, or asks to learn from edits.
4. Preserve the article's facts, intent, title constraints, publishing context, and user-provided details.
5. Revise toward the user's real public-account voice, not a generic humanized style.

## Style Pass

When polishing a complete or revised article:

1. Apply `references/style-profile.md`.
2. Remove formulaic AI phrasing, inflated conclusions, generic transitions, and over-neat structure.
3. Keep concrete personal practice before abstract judgment.
4. Prefer natural, slightly colloquial wording over polished but generic summaries.
5. Keep useful clarity; do not make the article messy just to sound human.
6. Return the revised article unless the user asks for notes.

## Learning From Final Edits

When asked to learn from edits:

1. Require enough material to compare: AI draft and final edited draft.
2. Compare title, opening, structure, paragraph rhythm, sentence shape, word choice, deletions, additions, and ending.
3. Extract durable preferences only when repeated, explicitly confirmed, or clearly central to the voice.
4. Treat one-off edits as article-specific.
5. Update `references/style-profile.md` with compact rules only when the user asks to update the skill.

