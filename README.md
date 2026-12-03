# B1O / Personal OS

A single-page personal world built around the Crimson Eye intro, a scroll-to-enter transition, a project index, and a small interactive terminal.

## Publish

This repository uses the GitHub Pages Actions workflow at \`.github/workflows/pages.yml\`.

One-time repository setup:

1. Open **Settings → Pages**.
2. Under **Build and deployment**, set **Source** to **GitHub Actions**.
3. The workflow deploys automatically after every push to \`main\`. You can also start it manually from the **Actions** tab.

Live URL: https://b-1-o.github.io/-/

## Project information

Rubygram and Biogram app versions shown on the page come from the \`versions.json\` files in their respective repositories (currently \`12.9.2\` in both checked branches). Rubygram's development branch is \`ghost-mode-dev\`; Biogram's public branch is \`main\`.

Project descriptions and links are based on the repositories' README files.

## Stack

Plain HTML, CSS and JavaScript. No package installation, build step, external UI framework, or runtime API is required.
