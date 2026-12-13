# excalidraw

Automated hardened multi-architecture (`linux/amd64`, `linux/arm64`) static builds of [Excalidraw](https://github.com/excalidraw/excalidraw) (`master`) served on the latest `nginx:stable-alpine-slim`.

## Usage

```bash
docker pull ghcr.io/civiczai/excalidraw:latest
```

Available tags:
- `:latest`
- `:sha-<short>` (matches the upstream `excalidraw/excalidraw` commit SHA built into the image)

## Automation

A scheduled GitHub Actions workflow checks daily for `nginx:stable-alpine-slim` base image digest updates and performs a weekly refresh that compiles the latest `excalidraw/excalidraw` `master` commit and runs `apk upgrade --no-cache`. Build state is tracked on the multi-arch OCI index via `io.civiczai.upstream.fingerprint` annotations so unchanged runs are skipped cleanly.
