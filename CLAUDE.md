# Repository guidance

This repository manages a macOS system with Nix Darwin and Home Manager.

- Treat `flake.nix`, `configuration.nix`, `home.nix`, and files under `home/` as the primary configuration surface.
- Preserve `homebrew.onActivation.cleanup = "zap"`; it is an intentional reproducibility safeguard.
- Do not commit `.no-mistakes/` or generated validation evidence.
- Prefer reproducible, declarative changes over machine-local setup steps.
- For pull request reviews, report only actionable correctness, security, reliability, or maintainability findings introduced by the change. Include file and line references when possible.
