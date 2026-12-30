#!/usr/bin/env bash
# Render static-site build: install the .NET 8 SDK, then publish the Blazor WASM app.
set -euo pipefail

DOTNET_CHANNEL="${DOTNET_CHANNEL:-8.0}"
DOTNET_INSTALL_DIR="${DOTNET_INSTALL_DIR:-$HOME/.dotnet}"
PUBLISH_DIR="${PUBLISH_DIR:-publish}"

export DOTNET_CLI_TELEMETRY_OPTOUT=1
export DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1
export DOTNET_NOLOGO=1
# Minimal Linux images may not ship libicu; invariant mode lets the SDK publish anyway.
export DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1

curl -sSL https://dot.net/v1/dotnet-install.sh -o /tmp/dotnet-install.sh
bash /tmp/dotnet-install.sh --channel "$DOTNET_CHANNEL" --install-dir "$DOTNET_INSTALL_DIR"

export DOTNET_ROOT="$DOTNET_INSTALL_DIR"
export PATH="$DOTNET_ROOT:$PATH"

dotnet --info
dotnet publish LoanSharkBlazor.csproj -c Release -o "$PUBLISH_DIR"

test -f "$PUBLISH_DIR/wwwroot/index.html"
