---
inclusion: always
name: naming-discipline
description: Naming and placement rules for utility functions, helper functions, shared modules, namespaces, and generic containers. Use when adding, moving, reviewing, or renaming such code.
---
# Naming Discipline

Use this guidance whenever implementing or reviewing a new utility or helper function.

Generic naming is a symptom of intellectual lethargy. The use of "catch-all" terms is strictly forbidden as they obscure the purpose of the code and invite architectural decay.

## 1. Identify the function's scope

- **Single entity**: used by one class, struct, or entity.
- **Module-specific**: tied to one file's implementation details.
- **Shared**: used across distinct entities or domains.

## 2. Apply the placement rubric

| Scope | Placement | Action |
| :--- | :--- | :--- |
| **Single entity** | Primary entity | Absorb the function into the primary entity. |
| **Module-specific** | Local module | Implement it as a private standalone function in the source file. |
| **Shared** | Domain module | Place it in a domain-specific module or namespace. |

## 3. Validate the name

Reject generic container or qualifier terms:

- `Helper`
- `Utils` (unless part of a specific domain such as `string_utils`)
- `Common`
- `Support`
- `Assistant`
- `Misc`

Name the action or functional domain explicitly.

- **Describe the "What," not the "Role":** A name should describe what the code does or the domain it serves, not that it "helps" another component.
- **Cognitive Load > File Count:** The overhead of creating multiple small, precisely named files is negligible compared to the cost of searching through a generic `Common` wasteland.
- **PR as the Crucible:** Imprecision during prototyping is acceptable, but all generic naming must be purged before the Peer Review (PR) phase.

## Examples

| Bad pattern | Good pattern | Reason |
| :--- | :--- | :--- |
| `Helper::trimString()` | `string_utils::trim()` | Names the domain and action. |
| `Common::validateDate()` | `date_validator::validate()` | Names the purpose. |
| `ProjectHelper::getCoord()` | `coordinate_conversion::getCoord()` | Names the domain. |
| `Utils::calcOffset()` | `memory_layout::calcOffset()` | Names the responsibility. |

When a `Helper` or `Common` class or namespace appears, apply the rubric, then refactor it to the narrowest useful scope and rename it for that domain.
