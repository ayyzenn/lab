#!/usr/bin/env bash

set -euo pipefail

# Variables
ANACONDA_URL="https://repo.anaconda.com/archive/Anaconda3-2025.06-0-Linux-x86_64.sh"
ANACONDA_INSTALLER="Anaconda3-2025.06-0-Linux-x86_64.sh"
ANACONDA_INSTALL_DIR="$HOME/anaconda3"

# 1. Update system and install DOSBox
echo "Updating package lists and installing DOSBox..."
sudo apt-get update && sudo apt-get upgrade -y
sudo apt-get install -y dosbox
sudo snap install curl
echo "DOSBox installation completed."

# 2. Download Anaconda installer (only if not already present)
if [ -f "$ANACONDA_INSTALLER" ]; then
    echo "Anaconda installer already exists. Skipping download."
else
    echo "Downloading Anaconda installer from: $ANACONDA_URL"
    curl -L -o "$ANACONDA_INSTALLER" "$ANACONDA_URL"
    chmod +x "$ANACONDA_INSTALLER"
    echo "Download complete."
fi

# 3. Run Anaconda installer in silent mode
echo "Running Anaconda installer in silent batch mode..."
bash "$ANACONDA_INSTALLER" -b -p "$ANACONDA_INSTALL_DIR"
echo "Anaconda installed at $ANACONDA_INSTALL_DIR."

# 4. Configure ~/.bashrc for Anaconda
echo "Configuring ~/.bashrc to include Anaconda..."
{
  echo ""
  echo "# >>> conda initialize >>>"
  echo "# !! Contents within this block are managed by 'conda init' !!"
  echo "__conda_setup=\"\$('$ANACONDA_INSTALL_DIR/bin/conda' 'shell.bash' 'hook' 2> /dev/null)\""
  echo "if [ \$? -eq 0 ]; then"
  echo "    eval \"\$__conda_setup\""
  echo "else"
  echo "    if [ -f \"$ANACONDA_INSTALL_DIR/etc/profile.d/conda.sh\" ]; then"
  echo "        . \"$ANACONDA_INSTALL_DIR/etc/profile.d/conda.sh\""
  echo "    else"
  echo "        export PATH=\"$ANACONDA_INSTALL_DIR/bin:\$PATH\""
  echo "    fi"
  echo "fi"
  echo "unset __conda_setup"
  echo "# <<< conda initialize <<<"
} >> "$HOME/.bashrc"
echo "Configuration added."

# 5. Apply changes to current shell
echo "Sourcing ~/.bashrc to apply Anaconda to this shell session..."
source "$HOME/.bashrc"

# 6. Verify installations
echo "Verifying installations..."
echo -n "DOSBox version: "
dosbox --version || echo "Failed to get DOSBox version."

echo "All done! DOSBox and Anaconda are now installed and ready to use."
