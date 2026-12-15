---
name: documentation-authoring
description: Use when writing, updating, reviewing, or validating documentation, including API comments, design documents, user-facing guides, and operational instructions.
category: documentation
scope: global
dependencies: []
---

# Documentation Authoring

Write documentation that explains the intended product, interface, or workflow clearly and durably. Treat documentation as part of the maintained design, not a transcript of the immediate implementation task.

## Describe purpose and behavior

- Describe the application, component, interface, or workflow in present tense unless its temporal state is essential to the reader.
- Explain its purpose, responsibilities, boundaries, and observable behavior at the level appropriate to the document.
- Document the intended enduring design when the reader needs that context, even when implementation is incremental.
- Do not label something a "skeleton," "placeholder," or work-in-progress solely because of its current implementation state. State temporary limitations only when they materially affect use, integration, safety, or correctness.
- Do not describe the task, code-review state, generation process, or recent edits unless that information is the document's purpose.

## Preserve extensibility

- Use protocol-, transport-, and implementation-neutral terms when the design supports multiple alternatives.
- Name a specific technology, protocol, or provider only when it is a deliberate required constraint or necessary for accurate instructions.
- When the intended abstraction is unclear, ask the human whether the documentation should describe the current implementation, the intended design, or both.

## Comments and API documentation

- Document public APIs and non-obvious internal code with purpose, contracts, ownership/lifetime constraints, effects, error behavior, and important rationale as applicable.
- Do not narrate obvious syntax or restate names without adding meaning.
- Keep comments accurate as code evolves; remove stale implementation-status wording rather than preserving it as history.
- Prefer concise prose. Use examples, references, diagrams, or detailed operational steps only when they clarify behavior that prose alone cannot.

## Review and validation

- Review documentation for factual accuracy, intended scope, audience, tense, grammar, and terminology before treating automated documentation output as complete.
- Documentation generators verify structure and rendering; they do not prove that prose is grammatical, clear, semantically accurate, or aligned with design intent.
- Run the repository's relevant documentation generator, formatter, link checker, or lint target when available, and report any checks not run.
- For changes that express a consequential product or design decision, preserve the explicit human decision in the repository's decision record when one exists.

## Completion report

State the documentation files changed, the intent and audience covered, validation performed, and any remaining ambiguity or validation gap.