#!/bin/bash
# ==========================================
#  Blueprint Installer by Zraxtur || Host
# ==========================================

echo "=== Installer Blueprint ==="
read -p "Lanjut install? (y/n): " jawab

if [[ "$jawab" == "y" || "$jawab" == "Y" ]]; then
    echo ">>> Proses install dimulai..."

    # Update & install dependencies
    sudo apt-get update -y
    sudo apt-get install -y ca-certificates curl gnupg zip unzip git wget

    # Install NVM
    echo "[1/6] Install NVM..."
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash

    # Reload shell agar nvm dikenali
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

    # Install NodeJS 20 via nvm
    echo "[2/6] Install NodeJS v20..."
    nvm install 20

    # Tambahan cara install NodeJS via nodesource (jika gagal nvm)
    echo "[3/6] Setup NodeSource Repository..."
    sudo mkdir -p /etc/apt/keyrings
    curl -fsSL https://deb.nodesource.com/gpgkey/nodesource-repo.gpg.key \
      | sudo gpg --dearmor -o /etc/apt/keyrings/nodesource.gpg

    echo "deb [signed-by=/etc/apt/keyrings/nodesource.gpg] https://deb.nodesource.com/node_20.x nodistro main" \
      | sudo tee /etc/apt/sources.list.d/nodesource.list

    sudo apt-get update
    sudo apt-get install -y nodejs

    # Install Yarn
    echo "[4/6] Install Yarn..."
    npm install -g yarn

    # Masuk ke folder Pterodactyl
    echo "[5/6] Masuk ke folder /var/www/pterodactyl..."
    cd /var/www/pterodactyl || { echo "Folder /var/www/pterodactyl tidak ada!"; exit 1; }

    # Install dependencies Pterodactyl pakai Yarn
    yarn

    # Download Blueprint Framework release terbaru
    echo "[6/6] Download Blueprint Framework..."
    wget "$(curl -s https://api.github.com/repos/BlueprintFramework/framework/releases/latest \
      | grep 'browser_download_url' | cut -d '"' -f 4)" -O release.zip

    unzip release.zip
    chmod +x blueprint.sh

    echo "=== Jalankan Blueprint ==="
    bash blueprint.sh
else
    echo ">>> Install dibatalkan."
    exit 0
fi
