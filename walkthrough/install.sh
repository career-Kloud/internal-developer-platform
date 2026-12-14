
#!/usr/bin/env bash

set -Eeuo pipefail

# ============================================================
# Terraform Installation Configuration
# ============================================================

TERRAFORM_VERSION="1.17.1"
TFENV_ROOT="${TFENV_ROOT:-${HOME}/.tfenv}"
TFENV_BIN="${TFENV_ROOT}/bin"

export DEBIAN_FRONTEND=noninteractive

# ============================================================
# Logging and Error Handling
# ============================================================

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*"
}

error_handler() {
    log "ERROR: Command failed at line ${1}"
    exit 1
}

trap 'error_handler $LINENO' ERR

# ============================================================
# Validate Privileges
# ============================================================

if [[ "$(id -u)" -ne 0 ]]; then
    log "ERROR: Run this script with root privileges."
    exit 1
fi

# ============================================================
# Install Dependencies
# ============================================================

log "Updating package repositories..."

apt-get update

log "Installing required packages..."

apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    git \
    unzip \
    gnupg \
    software-properties-common

apt-get clean
rm -rf /var/lib/apt/lists/*

# ============================================================
# Install tfenv
# ============================================================

log "Installing tfenv..."

if [[ ! -x "${TFENV_BIN}/tfenv" ]]; then

    if [[ -d "${TFENV_ROOT}" ]]; then
        log "Existing tfenv directory found but executable is missing."
        exit 1
    fi

    git clone --depth=1 \
        https://github.com/tfutils/tfenv.git \
        "${TFENV_ROOT}"
else
    log "tfenv already installed."
fi

# ============================================================
# Configure PATH
# ============================================================

export PATH="${TFENV_BIN}:${PATH}"

BASHRC="${HOME}/.bashrc"
PATH_ENTRY='export PATH="$HOME/.tfenv/bin:$PATH"'

if [[ -f "${BASHRC}" ]] &&
   ! grep -Fqx "${PATH_ENTRY}" "${BASHRC}"; then
    echo "${PATH_ENTRY}" >> "${BASHRC}"
fi

# ============================================================
# Install Required Terraform Version
# ============================================================

log "Installing Terraform ${TERRAFORM_VERSION}..."

tfenv install "${TERRAFORM_VERSION}"

log "Selecting Terraform ${TERRAFORM_VERSION}..."

tfenv use "${TERRAFORM_VERSION}"

hash -r

# ============================================================
# Validate Installation
# ============================================================

log "Validating Terraform installation..."

if ! terraform version | grep -Fq "Terraform v${TERRAFORM_VERSION}"; then
    log "ERROR: Terraform version validation failed."
    exit 1
fi

log "Terraform installation successful."

terraform version

log "Installed Terraform versions:"
tfenv list

log "Installation completed successfully."

# to complete
sudo -s echo 'export PATH="/root/.tfenv/bin:$PATH"' >> /root/.bashrc
source /root/.bashrc