# B1O // Development Environment

An interactive Linux-style workspace for the development of Rubygram and Biogram.

## Live site

https://b-1-o.github.io/-/

## Workspace

- **Crimson Eye portal:** the original high-density 3D spherical ASCII renderer, including the supplied reference texture, spring-damped cursor tracking, micro-saccades, pupil response and natural blinking.
- **Overview:** current project branch, repository HEAD, toolchain, last published IPA and CI state.
- **Development log:** recent commits from the selected branch with direct links to GitHub diffs.
- **IPA artifacts:** published GitHub pre-releases with direct IPA and dSYM asset links.
- **CI / build logs:** real Actions run states and job-step summaries; full runner output remains on GitHub.
- **Branches:** actual remote branch heads.
- **Terminal:** local read-only commands: `help`, `status`, `projects`, `log`, `builds`, `branches`, `open rubygram`, `open biogram`, `refresh`, `clear`.

The tracked development branch and the branch used for the latest published IPA are shown separately because they may differ.

## Data sources

Public GitHub REST API endpoints for repository branches, commits, Actions runs and releases. A checked-in public snapshot is used as a fallback if the API is temporarily unavailable or rate-limited. The latest IPA links point to the release assets in the original Rubygram and Biogram repositories.

## Publish

GitHub Pages deploys from `main` through `.github/workflows/pages.yml`. The workflow validates the complete HTML, the original eye renderer, embedded reference texture, favicon and inline JavaScript syntax before deployment.

Repository setting: **Settings → Pages → Build and deployment → Source → GitHub Actions**.
