# Self-host the blog on the homelab instead of GitHub Pages

The blog moves from GitHub Pages to a static nginx container on the homelab, reached through the existing Cloudflare tunnel. GitHub Pages is free and more available, but self-hosting gives control over how the site is built and served, and consolidates it with the other services already running there.

## Consequences

- The blog is offline whenever the homelab, its power or its internet connection is. There is deliberately no failover.
- Pushing to `main` no longer makes a post visible: **Publish** and **Deploy** are separate steps (see `GLOSSARY.md`).
- GitHub Pages is retired rather than kept as a standby, so `becdetat.github.io/becdetat.com` no longer redirects, and going back means setting Pages up again.
