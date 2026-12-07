# ABBAS SAAD — Cloud Desktop

**ABBAS SAAD** is a personal Kali Linux cloud desktop powered by GitHub Actions, a project-owned container image in GitHub Container Registry (GHCR), noVNC, TigerVNC, Websockify, XFCE, and Cloudflare Tunnel.

## Architecture

- **Kali desktop image:** built from `Dockerfile` and published to `ghcr.io/abbas2487248/abbas-saad-kali`.
- **noVNC:** complete upstream source is vendored in `vendor/noVNC/`; its version and upstream license are retained.
- **TigerVNC, Websockify, XFCE and Kali tools:** installed into the project container image during image build, not on every desktop launch.
- **Cloudflared:** downloaded from this repository's release mirror.
- **Browser connection:** Cloudflare Quick Tunnel forwards HTTPS/WebSocket traffic to noVNC.

## First-time setup

1. Open **Actions → Sync noVNC Full Source** and run the workflow.
2. The sync workflow imports the official noVNC 1.7.0 source into `vendor/noVNC/`.
3. After sync succeeds, **Build ABBAS SAAD Kali Image** starts automatically. You can also run it manually.
4. Wait for the image build to finish and confirm that it published the GHCR image.
5. Open **Actions → Kali Linux Cloud Desktop → Run workflow**.
6. Open the run summary and select **Open Kali Desktop**.

## Rebuild the image

Run **Build ABBAS SAAD Kali Image** after changing the Dockerfile, startup script, noVNC source, or installed tool list. The desktop workflow pulls the prebuilt project image and does not run apt installation steps.

## Included tools

- Kali Linux Rolling base
- XFCE4 desktop and terminal
- noVNC 1.7.0 browser client
- TigerVNC and Websockify
- Python 3 and PHP CLI
- Firefox ESR
- Git, Nmap, SQLmap, curl, wget, editors and common utilities

## Dashboard

The dashboard source is in `dashboard/`.

To publish it:
1. Open **Settings → Pages** in this repository.
2. Under **Build and deployment**, select **GitHub Actions** as the source.
3. Run **Deploy ABBAS SAAD Dashboard**.
4. GitHub Pages will show the published website address in the deployment workflow.

## Important limits and security

- GitHub Actions provides compute; GHCR stores the project image; Cloudflare provides the public tunnel. This is not a fully offline or infrastructure-independent server.
- The first image build downloads the Kali base image and packages from upstream repositories. Later desktop starts pull the prebuilt image from GHCR instead of reinstalling packages.
- Cloudflare Quick Tunnel URLs are temporary and can change after each run.
- The current desktop session can run for up to **6 hours**.
- VNC is configured without a separate VNC password. Treat the temporary tunnel URL as a secret and do not share it. Add authentication before exposing sensitive services.
- Do not put GitHub tokens, passwords, or other secrets in repository files.
- Use this environment only for authorized learning, testing, and administration.

## Main files

- `.github/workflows/sync-novnc.yml` — imports the complete noVNC source.
- `.github/workflows/build-kali-image.yml` — builds and publishes the project image to GHCR.
- `.github/workflows/kali-desktop.yml` — starts the prebuilt image and Cloudflare tunnel.
- `Dockerfile` — defines the project Kali image.
- `docker/start-desktop.sh` — starts TigerVNC, XFCE and Websockify.
- `vendor/noVNC/` — complete noVNC source after the sync workflow runs.
- `dashboard/` — web dashboard.
