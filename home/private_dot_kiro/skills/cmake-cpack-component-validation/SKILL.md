---
name: cmake-cpack-component-validation
description: Validate a CMake component through configuration, target builds, focused CTest execution, staged installation, CPack artifact inspection, and separate full-package diagnosis.
category: global
scope: cross-repository
dependencies: []
---

# CMake CPack Component Validation

Use this skill after adding or changing a CMake library, executable, generated artifact, install rule, CPack component, or component package name.

## Inputs

Before running validation, identify:

- The CMake preset or configure arguments.
- The build directory.
- Production and generated target names.
- Focused test target names and CTest selector.
- CPack component name.
- Expected package artifact name and generator.
- Required installed runtime paths.
- Files that must not appear in the runtime component, such as tests, fixtures, private headers, or development-only artifacts.

## 1. Configure Without Disturbing Existing Build State

Prefer the repository's already-configured build directory when it matches the source tree and required options. Reconfigure only when the target or install rules changed, or when the build is not configured for the requested validation; use the project-supported preset or explicit arguments:

```sh
cmake --preset <preset>
```

If the project does not use presets:

```sh
cmake -S <source-dir> -B <build-dir> <configure-options>
```

Stop on configuration failure. Do not delete or replace a usable build directory, and do not substitute undeclared local paths, reference-checkout headers, generated outputs, or libraries to force configuration to succeed.

## 2. Build Production and Generated Targets

Build the changed library, executable, required generated-artifact targets, and any project aggregation target:

```sh
cmake --build <build-dir> --target <library-target> <executable-target> <generated-target> <aggregate-target>
```

Confirm the expected executable and generated outputs exist in their configured output locations. When generated artifacts are part of the component contract, confirm the owning target depends on their generation rather than relying on a previously populated build tree.

## 3. Build and Run Focused Tests

Build changed test targets:

```sh
cmake --build <build-dir> --target <test-target> [<test-target> ...]
```

Run the focused test set:

```sh
ctest --test-dir <build-dir> --output-on-failure -R '<test-selector>'
```

Use a broader aggregate test target only when validating the aggregate's intended scope. Record whether that aggregate includes unit, integration, or system tests; do not infer its scope from its name.

## 4. Generate and Inspect the Component Package

Generate only the changed CPack component:

```sh
cpack --config <build-dir>/CPackConfig.cmake -D CPACK_COMPONENTS_ALL=<component-name>
```

Confirm the expected component artifact was created. Inspect its metadata and contents using the tool appropriate for the configured generator:

- Debian: `dpkg-deb --info` and `dpkg-deb --contents`. Inspect control metadata separately with `dpkg-deb --control <package> <temporary-directory>` or `dpkg-deb --ctrl-tarfile`; control scripts such as `postinst` are not part of the installed runtime payload.
- RPM: `rpm -qip` and `rpm -qlp`.
- Archive: `tar -tf`.
- Other generators: the project-supported package inspection command.

Verify every required runtime path is present. Verify excluded tests, fixtures, private headers, and development-only files are absent. Verify expected package control scripts through the control-metadata inspection, separately from the staged runtime tree. For package control scripts that apply permissions through pathname globs, inspect the staged file set and validate shell expansion with at least one matching file; do not treat a quoted wildcard or a no-match case as successful permission coverage.

## 5. Stage the Component Install

Stage the component without installing into a system location:

```sh
stage_dir="$(mktemp -d)"
DESTDIR="$stage_dir" cmake --install <build-dir> --component <component-name>
```

A project may use absolute runtime destinations. Always use a staging prefix for those destinations; a permission failure from a direct install into `/opt`, or another system path is not evidence that component validation succeeded. Inspect the staged tree and record the staging path while reporting validation. Remove it only after inspection is complete.

## 6. Diagnose Full-Package Health Separately

Run the repository-wide package command independently:

```sh
cmake --build <build-dir> --target package
```

If it fails, identify the failing component and the exact install or packaging rule responsible. A successful component-specific package does not excuse a full-package failure. Conversely, an unrelated full-package failure does not invalidate an otherwise successful, inspected component.

Do not add empty runtime directories, suppress install rules, or otherwise change package contents merely to make a package command pass. Escalate the runtime-contract decision to the package owner.

## Validation Record

Report:

- Configure, build, test, CPack, install-stage, and full-package commands with exit results.
- Built target names and locations of required generated outputs.
- Focused CTest selector and pass/fail counts.
- Component name, artifact path, generator, and inspection result.
- Required included paths and verified exclusions.
- Stage directory path.
- Any unrelated environmental or repository-wide failures, clearly separated from component acceptance.
