# Project Map

This file describes the recommended project layout. Adjust it to match your own project.

## Root

```text
<PROJECT_ROOT>
```

## Memory And Context

- `AGENTS.md`: project entry rules and default behavior.
- `project-memory/MEMORY.md`: project memory index.
- `project-memory/decisions.md`: confirmed decisions and rationale.
- `project-memory/worklog.md`: current work records and handoff notes.
- `context/CLAUDE.md`: stable context directory rules.
- `context/project-facts.md`: confirmed long-term project facts.
- `workspace/CLAUDE.md`: active work directory rules.
- `workspace/current-work.md`: current work, blockers, and next steps.
- `drafts/CLAUDE.md`: draft directory rules.
- `drafts/inbox.md`: unconfirmed ideas, raw materials, and questions.

## Article Storage

- `context/articles/`: finalized published or reusable articles.
- `workspace/articles/`: active drafts and revisions.
- `drafts/articles/`: inactive or unconfirmed drafts.

## Update Policy

- Put durable workflow instructions in skills.
- Put project-specific facts and decisions in project memory.
- Put stable facts in `context/`.
- Put active work in `workspace/`.
- Put unconfirmed material in `drafts/`.

