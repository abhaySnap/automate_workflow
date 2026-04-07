---
name: figma-ui-component
description: Generate reusable UI components from Figma MCP using strict sequential chain processing, auto-detect the framework from the project, preserve real Figma names for assets, and avoid pages, business logic, and parallel component generation.
---

# Figma UI Component Skill

## Goal

Use this skill when the task is to generate or regenerate **UI components only** from Figma.

This skill is for:
- reusable components
- selected Figma components
- framework-aware UI generation

This skill is **not** for:
- full page generation
- navigation flows
- API integration
- business logic
- state management implementation
- documentation generation

## Framework Detection

Always auto-detect the target framework from the repository. Do not ask the user for the framework if it can be inferred from the project structure.

Detect using repository signals such as:
- Flutter: `pubspec.yaml`, `lib/`, `.dart`
- React: `package.json`, `.tsx`, `.jsx`
- Angular: `angular.json`, `.ts`

Generate code in the style and folder conventions of the detected framework.

## Mandatory Chain Component Rule

Process components in a strict chain.

Never process multiple components in parallel.

Always follow this state flow for component work:

`PENDING -> IN_PROGRESS -> DONE -> NEXT`

For each component, fully complete all work before starting the next one:
1. inspect the selected Figma component
2. fetch required MCP context
3. determine naming
4. generate component code
5. export or map assets
6. place files in the correct project location
7. validate the result against the project structure and component rules
8. mark that component complete
9. only then move to the next component

If multiple components are requested, keep the output deterministic and sequential.

## Strict Figma MCP Execution Order

When Figma MCP is available, always process in this order:
1. `get_metadata`
2. `get_screenshot`
3. `get_design_context`

Do not reorder these steps.
Do not run them in parallel.
Do not skip a step unless it is unavailable.

## Scope Rules

Generate **component-level UI only**.

Allowed:
- buttons
- cards
- input fields
- banners
- tiles
- reusable sections
- atomic and composite components

Not allowed:
- app-level scaffolding
- route setup
- service layers
- repositories
- bloc/store/provider logic unless the user explicitly asks outside this skill

## Source Selection Rules

Prefer generating from:
- Figma Components
- clearly reusable groups or layers only when they represent a component

Ignore anything that is not a component candidate.

## Ignore Rules

Ignore:
- decorative-only layers
- hidden layers
- comments
- annotations
- guides
- spacing helpers
- debug overlays
- non-functional background effects unless they are visually required by the component itself

## Naming Rules

Use real Figma names as the source of truth.

### Component naming
Normalize component names into framework-appropriate code names.

Recommended normalization:
- file names: `snake_case` or framework-standard file naming
- class/component names: `PascalCase`

Example:
- `Primary Button` -> file: `primary_button.dart`
- class/component: `PrimaryButton`

### Asset naming
Never keep random exported hash names.

Always rename exported assets using the actual Figma layer or asset name.

Normalize asset file names by:
- trimming whitespace
- converting spaces to `_`
- using lowercase unless project convention requires otherwise
- preserving meaningful prefixes like `ic_`, `img_`, `banner_`

Examples:
- `Home Icon` -> `home_icon.svg`
- `Banner Login` -> `banner_login.png`

## Styling Rules

Prefer project theme tokens and existing design tokens when available.

Use this preference order:
1. existing project tokens / theme / design system
2. existing shared UI constants
3. exact Figma values only when no tokenized equivalent exists

Do not introduce unnecessary hardcoded values if the project already has a token system.

## Component Quality Rules

Every generated component must be:
- UI only
- reusable
- prop-driven or parameter-driven where appropriate
- stateless by default unless the component truly requires local UI state
- aligned with the detected framework’s conventions
- placed in the correct component/widget folder for that project

Do not embed:
- business rules
- API calls
- repository calls
- domain logic
- navigation orchestration unless it is intrinsic to the component and already present in the project pattern

## Existing File Behavior

If the target component already exists, prefer deterministic regeneration.

Default behavior:
- overwrite the generated component file cleanly
- preserve project conventions
- avoid partial merge behavior unless the task explicitly asks for incremental editing

## Output Rules

Generate only what is necessary for the component task:
- component code
- required assets or asset references
- minimal supporting code only if required by the framework convention

Do not generate:
- README files
- extra markdown files
- architecture notes
- explanatory documents
- unrelated boilerplate

## Placement Rules

Place generated output in the project’s existing component structure.

Examples:
- Flutter: component/widget directories under the existing `lib/` structure
- React: existing `components/` or feature component folders
- Angular: existing component folders under `src/app/` or feature modules

Do not invent a new folder structure if the repository already has one.

## Execution Checklist

Before finishing each component, verify:
- framework was detected correctly
- Figma MCP steps were executed in order
- component scope stayed UI-only
- naming follows Figma names and project conventions
- no hashed asset names remain
- no parallel component processing occurred
- files were placed in the correct folder
- output matches the visual intent of the Figma component

## Use This Skill When

Use this skill when the user asks to:
- generate a component from Figma
- convert a Figma component into code
- regenerate reusable UI from Figma
- export assets using real Figma names
- process multiple components one by one in sequence

## Do Not Use This Skill When

Do not use this skill for:
- whole screen generation
- full flow generation
- API integration
- architecture refactoring
- business logic generation
- documentation tasks