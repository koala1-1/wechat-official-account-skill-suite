# Image Quality Gate

Check generated images before presenting them.

## Pass Criteria

The image should:

- match the selected style baseline
- use a warm gray or beige soft background when using the default style
- have delicate linework and soft coloring
- keep characters large and readable
- preserve recurring character identity
- use few props
- use few annotations
- express one clear core action or metaphor
- fit the scene plan

## Fail Criteria

Regenerate or revise the prompt if the image is:

- cluttered
- flat or low-detail
- off-style
- too text-heavy
- too diagram-like
- generic cartoon style
- pure white black-line sketch when the selected style requires soft color
- identity-breaking
- wrong cat markings
- locked to the repeated desk upper-body composition without reason

## Reporting

When reporting final generated images, mention only saved file paths unless the user asks for prompts or quality notes.

