#!/bin/bash
# A simple script to set up system on SBC like Raspberry Pi
#
set -eo pipefail
set -x

CURRENT_DIR="$(pwd)"


install_apt_packages() {
    local step="apt_packages_installed"
    if already_done "$step"; then echo "✓ Apt packages already installed"; return; fi

    sudo apt update
    sudo apt upgrade -y

    sudo apt install -y \
        tmux vim git curl wget axel python3-venv zsh \
        automake gcc g++ xclip

    log_done "$step"
    echo "✓ Apt packages installed"

}


install_lazygit() {
    local step="lazygit_installed"
    if already_done "$step"; then echo "✓ LazyGit already installed"; return; fi

    LAZYGIT_VERSION=$(curl -s https://api.github.com/repos/jesseduffield/lazygit/releases/latest | grep tag_name | cut -d '"' -f 4)
    wget -qO /tmp/lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/download/${LAZYGIT_VERSION}/lazygit_${LAZYGIT_VERSION#v}_Linux_x86_64.tar.gz"
    tar xf /tmp/lazygit.tar.gz -C /tmp
    sudo install /tmp/lazygit /usr/local/bin
    log_done "$step"
    echo "✓ LazyGit installed"
}

install_docker() {
    local step="docker_installed"
    if already_done "$step"; then echo "✓ Docker already installed"; return; fi

    sudo apt-get remove -y docker docker-engine docker.io containerd runc || true
    sudo apt-get update
    sudo apt-get install -y \
        ca-certificates curl gnupg lsb-release

    sudo mkdir -p /etc/apt/keyrings
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

    echo \
      "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
      $(lsb_release -cs) stable" | \
      sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

    sudo apt-get update
    sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

    # Add current user to docker group
    sudo groupadd -f docker
    sudo usermod -aG docker "$USER"

    log_done "$step"
    echo "✓ Docker installed (log out and back in to use without sudo)"
}


main() {
    install_apt_packages
    install_lazygit
    install_docker
}

main "$@"

