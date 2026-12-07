# ABBAS SAAD — Cloud Desktop

**ABBAS SAAD** is a personal cloud desktop project powered by GitHub Actions.

## Included

- Kali Linux Rolling in a Docker container
- XFCE4 graphical desktop
- noVNC browser access
- Python 3, PHP CLI, Git, Nmap and SQLmap
- Cloudflare Quick Tunnel for temporary browser connectivity
- Arabic/English dashboard in `dashboard/`
- GitHub Actions controls to start, stop, or check the desktop workflow

## Dashboard

The dashboard source is in `dashboard/`.

To publish it:
1. Open **Settings → Pages** in this repository.
2. Under **Build and deployment**, select **GitHub Actions** as the source.
3. Run the **Deploy ABBAS SAAD Dashboard** workflow, or push a change under `dashboard/`.
4. GitHub Pages will show the published website address in the deployment workflow.

Expected Pages address (after Pages is enabled):
`https://abbas2487248.github.io/Abbas_Saad/`

## Start the desktop

1. Open **Actions → Kali Linux Cloud Desktop**.
2. Select **Run workflow** on the `main` branch.
3. Wait for the workflow to finish its setup steps.
4. Open the workflow run summary and select **Open Kali Desktop**.
5. Use the browser-based noVNC page to connect.

## Stop or check a session

1. Open **Actions → ABBAS SAAD - Desktop Controls**.
2. Select **Run workflow**.
3. Choose one action:
   - `status` — lists recent Kali desktop runs.
   - `stop` — requests cancellation of active or queued Kali desktop runs.
   - `start` — dispatches the Kali desktop workflow.
4. Run the selected action.

The dashboard buttons open the relevant GitHub Actions pages. GitHub account authentication is required to operate workflows; no access token is stored in the dashboard.

## Important limits and security

- The current desktop workflow has a maximum runtime of **6 hours**.
- Cloudflare Quick Tunnel URLs are temporary and can change after each new run. They are not a permanent address.
- The dashboard does not contain a separate password login. Access control is provided by GitHub repository permissions and GitHub Pages visibility settings.
- Do not put GitHub tokens, passwords, or other secrets in dashboard files or commit them to the repository.
- This is a personal development environment. Do not expose sensitive services or use it for unauthorized access.

## Main files

- `.github/workflows/kali-desktop.yml` — launches Kali Linux and noVNC.
- `.github/workflows/abbas-saad-control.yml` — start, stop, and status controls.
- `.github/workflows/deploy-abbas-saad-dashboard.yml` — publishes the dashboard with GitHub Pages.
- `dashboard/index.html` — dashboard page.
- `dashboard/style.css` — dashboard design.
- `dashboard/app.js` — small client-side interactions.
