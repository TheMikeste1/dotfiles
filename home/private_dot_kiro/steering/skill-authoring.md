---
inclusion: fileMatch
fileMatchPattern:
  - ".agents/skills/*/SKILL.md"
  - ".kiro/skills/*/SKILL.md"
---
# Skill Authoring

Apply these rules when creating, updating, or reviewing a reusable skill.

## Naming and scope

- The skill directory name and YAML `name` must match.
- Name the skill after the problem it solves or the functional domain it covers.
- When a skill belongs to one domain, use the naming convention established by
  the collection that owns it.
- Do not encode a repository, product, component, or application name in a
  reusable skill's name unless the skill intentionally applies only to it.

## Separate reusable contracts from project conventions

- State the framework, library, protocol, or platform behavior that forms the
  reusable contract.
- Treat source layout, build variables, package metadata, install paths,
  generated APIs, test fixtures, service accounts, and permission modes as
  project-specific until verified in the target project.
- Use descriptive placeholders for project-owned names and paths.
- Tell the reader what source files, configuration, or APIs to inspect before
  copying an example.

## Scope metadata and evidence

- For a reusable skill, add front-matter fields for `category`, `scope`, and `dependencies` when they clarify where the skill applies. Use values such as `global`, `<project_name>-specific`, or `repository-specific`; do not make readers infer portability from examples alone.
- When a skill is derived from one implementation, record the stable behavior and the observed project-specific adaptation points before generalizing it. Inspect representative alternatives when the skill claims cross-repository applicability.
- If an implementation task requires a literal reference copy before reduction, keep that copy and the reduction review as separate, auditable steps. Do not silently replace provenance-preserving work with a hand-recreated or pre-refactored equivalent.

## Do not overgeneralize

- Preserve required technical behavior rather than replacing it with vague,
  technology-neutral advice.
- Do not invent target names, generated APIs, build variables, configuration
  values, package metadata, or deployment settings.
- When a pattern is optional or varies by project, state the condition that
  makes it applicable.

## References and validation

- Use relative links for sibling skills.
- Reference an optional companion skill conditionally when it might not be
  installed in the target environment.
- Before finalizing, search for accidental repository, product, or application
  names and absolute local paths; check Markdown fences and links; and reread
  examples against the documented adaptation points.
