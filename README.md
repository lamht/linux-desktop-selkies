# Linux Desktop Selkies

A browser-accessible Linux desktop based on LinuxServer Selkies (Debian Trixie), with:

- Selkies' built-in desktop shell.
- Cốc Cốc browser, configured as the initial default HTTP/HTTPS handler.
- qBittorrent GUI.
- Persistent downloads in `/download`.
- GitHub Actions build and publish to GitHub Container Registry (GHCR).

## Container image

`ghcr.io/lamht/linux-desktop-selkies:latest`

The workflow builds `linux/amd64`. Pull requests build without publishing; pushes to `main` publish `latest` and a commit-SHA tag; version tags (`v*`) publish a version tag.

## Deploy

On the Docker host:

```bash
git clone https://github.com/lamht/linux-desktop-selkies.git
cd linux-desktop-selkies
mkdir -p config download
chmod 777 download
docker compose pull
docker compose up -d
```

Open **https://HOST:7902** and accept the self-signed certificate.

- Persistent desktop profile: `./config`
- Host downloads: `./download`, mounted as `/download` in the container.
- qBittorrent's initial save path: `/download`
- Incomplete downloads: `/download/.incomplete`

## Optional GPU access

For Intel/AMD VA-API on a host with working drivers, add this under the service:

```yaml
    devices:
      - /dev/dri:/dev/dri
```

GPU encoding depends on host drivers, permissions, and client codec support. CPU encoding remains available.

## Security

Restrict the Selkies port to your LAN or Tailscale. Do not expose an unauthenticated remote desktop directly to the public internet.

## Notes

- The base image provides Selkies' window manager and desktop shell; `SELKIES_DESKTOP=true` enables the shell.
- Cốc Cốc's official Linux download page currently labels its Debian/Ubuntu package experimental.
- This pull request adds the initial implementation. The first GitHub Actions run is the actual validation of package availability and image build.
