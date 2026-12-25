
  #!/usr/bin/env bash
  set -euo pipefail

  REPO="https://github.com/MohamedAziz-Khezami/nvim-config.git"
  NVIM_DIR="$HOME/.config/nvim"

  echo "==> Installing dependencies"
  if command -v apt-get >/dev/null; then
    sudo apt-get update
    sudo apt-get install -y git curl unzip build-essential ripgrep fd-find
    # Distro Neovim is too old for LazyVim: install the official release
    ARCH=$(uname -m); [ "$ARCH" = "aarch64" ] && ARCH=arm64
    curl -fLo /tmp/nvim.tar.gz \
      "https://github.com/neovim/neovim/releases/latest/download/nvim-linux-${ARCH}.tar.gz"
    sudo rm -rf /opt/nvim && sudo mkdir -p /opt/nvim
    sudo tar -xzf /tmp/nvim.tar.gz -C /opt/nvim --strip-components=1
    sudo ln -sf /opt/nvim/bin/nvim /usr/local/bin/nvim
    sudo ln -sf "$(command -v fdfind)" /usr/local/bin/fd 2>/dev/null || true
  elif command -v brew >/dev/null; then
    brew install neovim git ripgrep fd
  fi

  echo "==> Backing up any existing config"
  for d in "$NVIM_DIR" "$HOME/.local/share/nvim" "$HOME/.local/state/nvim" "$HOME/.cache/nvim"; do
    [ -e "$d" ] && mv "$d" "$d.bak.$(date +%s)"
  done

  echo "==> Cloning config"
  git clone "$REPO" "$NVIM_DIR"

  echo "==> Installing plugins (headless)"
  nvim --headless "+Lazy! restore" +qa

  echo "Done. Run: nvim"
