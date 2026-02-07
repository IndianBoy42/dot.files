```
ujust devmode

```
```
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
brew install tealdeer trash-cli yq dysk

brew install zig mold rustup uv
rustup default nightly
cargo install --locked wild-linker
brew install devcontainer
brew install cmake ninja
```

Doesnt work:
```
wget -O /tmp/nix https://install.determinate.systems/nix && chmod +x /tmp/nix && /tmp/nix install
```

TODO:
 - nordvpn
