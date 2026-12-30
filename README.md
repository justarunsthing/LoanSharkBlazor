# LoanShark

LoanShark is a Blazor WebAssembly loan calculator. It estimates monthly payments, total interest, and total cost for amortized loans, and can show a full payment schedule.

The app runs entirely in the browser. There is no backend, database, or API.

**Live site:** [https://justarunsthing-loanshark-blazor.onrender.com/](https://justarunsthing-loanshark-blazor.onrender.com/)

## Pages

| Path | Description |
| --- | --- |
| `/` | Home page |
| `/loanshark` | Loan calculator |
| `/themes` | Theme picker |

Currency is formatted as GBP (`en-GB`).

## Requirements

- [.NET 8 SDK](https://dotnet.microsoft.com/download/dotnet/8.0)

## Run locally

```bash
dotnet restore
dotnet run
```

Then open the URL printed in the terminal. The default HTTPS profile is `https://localhost:7193`.

## Publish

```bash
dotnet publish -c Release -o publish
```

The static site files are written to `publish/wwwroot`.

## Deploy to Render

This repo is set up as a Render **Static Site**. Render does not include the .NET SDK, so the build installs it first.

The deployed site is [https://justarunsthing-loanshark-blazor.onrender.com/](https://justarunsthing-loanshark-blazor.onrender.com/).

### Blueprint (recommended)

1. In the [Render Dashboard](https://dashboard.render.com), click **New → Blueprint**.
2. Connect `justarunsthing/LoanSharkBlazor`.
3. Use branch `main` and Blueprint path `render.yaml`.
4. Review the planned `loansharkblazor` static site, then click **Deploy Blueprint**.

`render.yaml` configures:

- Build command: `bash build.sh`
- Publish directory: `publish/wwwroot`
- Environment variable: `SKIP_INSTALL_DEPS=true`
- Rewrite: `/*` → `/index.html` with action **Rewrite**
- Header: `/**/*.wasm` → `Content-Type: application/wasm`

### Manual Static Site settings

If you create the site from **New → Static Site**, use:

| Setting | Value |
| --- | --- |
| Branch | `main` |
| Root Directory | leave empty |
| Build Command | `bash build.sh` |
| Publish Directory | `publish/wwwroot` |
| Environment | `SKIP_INSTALL_DEPS` = `true` |

Then add a rewrite rule:

| Source | Destination | Action |
| --- | --- | --- |
| `/*` | `/index.html` | **Rewrite** |

Use **Rewrite**, not **Redirect**. A redirect would change the browser URL to `/index.html` and break Blazor routing.

The rewrite is required because `/loanshark` and `/themes` are client-side routes, not files on the server. Opening or refreshing those URLs must still serve `index.html`.

Pushes to `main` redeploy automatically.

## Project layout

```text
Components/     Pages, layout, and UI
Helpers/        Loan calculation logic
Models/         Loan and payment models
wwwroot/        Static assets
build.sh        Render build script
render.yaml     Render Blueprint
```
