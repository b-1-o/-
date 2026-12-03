# B1O // Development Environment

An interactive Linux-style workspace for Rubygram and Biogram development. The opening sequence uses the original 3D spherical ASCII eye renderer from the supplied wallpaper project, including its reference texture, cursor tracking, blinking, and scroll-to-pupil transition.

## Live site

https://b-1-o.github.io/-/

## What is inside

- Project switcher for Rubygram and Biogram.
- Live public GitHub API data for branches, recent commits, Actions runs, release assets, and build metadata.
- Build panels link to the actual GitHub prerelease IPA assets; CI panels display real workflow job steps and link to raw runner logs.
- Terminal commands: `help`, `projects`, `status`, `branch`, `log`, `builds`, `open rubygram`, `open biogram`, `refresh`, and `clear`.

The latest published release and the tracked development branch are displayed separately. They can point to different branches; the interface does not pretend otherwise.

## Payload format

`app.html.gz` contains the self-contained application document, original eye renderer, and the reference texture. `index.html` is a small bootstrap loader that uses the browser's `DecompressionStream` API to unpack it. To inspect or edit the source locally:

```sh
gzip -dc app.html.gz > app.source.html
```

## Deploy

GitHub Pages is deployed through `.github/workflows/pages.yml` on pushes to `main`. The Pages source should be set to **GitHub Actions** under Settings → Pages.
