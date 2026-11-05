# Project Style & Conventions

This guide covers how we build, name, and describe things in this project. Keep choices clear, direct, and easy to follow as the game grows.

## 1. Architecture & Design Patterns

- **Data in Resources:** Keep shared state in `Resource` scripts such as `ProgressionData` and `CollectionData`. Keep it out of global singletons and player nodes so data stays separate from scene logic.
- **Reactive Setters:** Use setters on state resources to emit change signals when their values change. Don't scatter manual signal emissions across gameplay scripts.
- **Component Decoupling:** Have nodes communicate through signals and public methods. Let each component own its state; don't reach into sibling or parent internals.

## 2. Naming Conventions

- **Classes, Nodes, and Scripts:** Use `PascalCase` (for example, `ProgressionData.gd` and `TrashCan.tscn`).
- **Variables, Methods, and Signals:** Use `snake_case` (for example, `max_trash_capacity` and `coins_changed`).
- **File Paths:** Use lowercase names with hyphens or underscores, grouped by domain (for example, `entities/player/`, `objects/trash/`, and `resources/`).

## 3. Git Commit Workflow

Use Conventional Commits to keep the history clear.

- **Format:** `type(scope): subject`
- **Types:**
  - `feat` for a new feature or gameplay system
  - `refactor` for code restructuring without behavior changes
  - `fix` for a bug fix
  - `chore` for housekeeping, assets, or configuration
- **Atomic Changes:** Keep each commit focused on one coherent change. Don't mix unrelated work.
- **Subject:** Use lowercase and the imperative mood. Don't end with a period (for example, `feat(hud): bind coin counter to progression data`).
- **Body:** Use bullets when a commit spans multiple systems or explains an architectural choice. Keep each bullet focused on an outcome.
