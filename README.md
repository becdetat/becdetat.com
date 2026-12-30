# [Bec d'état](https://becdetat.com)

Rebecca Scott's Blog - <https://becdetat.com>

## Running the site locally

```sh
docker compose up -d --build
```

Then open <http://localhost:4050>. The page reloads when you save a change.

## Publishing

Commit and push to `main`. GitHub Actions builds the site and pushes the image to `ghcr.io/becdetat/becdetat.com`, tagged `latest` and `sha-<commit>`. Readers don't see the change until it is deployed.

## Deploying

The first time, copy [`deploy/compose.yaml`](deploy/compose.yaml) to its own folder on the homelab server. Then, from that folder:

```sh
docker compose pull && docker compose up -d
```

The site listens on `127.0.0.1:3131`, and the Cloudflare tunnel routes `becdetat.com` to it.

To roll back, change `latest` in that file to an older `sha-<commit>` tag and run the same command.
