```
ujust devmode

```

```bash
ujust bbrew
brew install kanata fish neovim yadm lsd bat zoxide bottom gh procs pueue rclone jj atuin fd jjui carapace
fish -c "curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher"
gh auth login
gh auth setup-git
flatpak install it.mijorus.gearlever
flatpak install dev.neovide.neovide
cargo install --locked cargo-binstall
rpm-ostree install kitty
brew install anomalyco/tap/opencode
brew install tealdeer trash-cli yq dysk watchexec

brew install mise zig mold rustup uv bacon
rustup default nightly
cargo install --locked wild-linker
brew install devcontainer
brew install cmake ninja
```

Doesnt work:

```bash
# wget -O /tmp/nix https://install.determinate.systems/nix && chmod +x /tmp/nix && /tmp/nix install
curl -L https://github.com/DavHau/nix-portable/releases/latest/download/nix-portable-$(uname -m) > ./nix-portable

chmod +x ./nix-portable
```

TODO:

- nordvpn
