# Contributing

Thanks for helping improve picatinny-riser-scad.

## Workflow

1. Open an issue (bug, feature, or **fit report**) before large changes.
2. Fork, create a branch, and make your change.
3. Install OpenSCAD 2021.01 or newer and run `make test`. All variants must pass.
4. Open a pull request describing what changed and why. Update `CHANGELOG.md` and the README parameter table if parameters change.

## Guidelines

- Keep every dimension a named parameter; no magic numbers in geometry code.
- New parameters need a validating `assert` when invalid values would break the model.
- Add or extend a variant in the `Makefile` for any new feature so CI covers it.
- Fit reports are the most valuable contribution: include printer, filament, `clearance` used, host rail brand, and whether it slid on freely, snug, or tight.

## Reporting problems

Use the issue templates. For anything safety-related, say so clearly in the title.

## Code of conduct

Be respectful and constructive. Harassment or personal attacks are not tolerated, and maintainers may remove comments or contributors who engage in them.
