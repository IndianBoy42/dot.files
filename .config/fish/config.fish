##################################
# conf.d scripts run before this 
##################################

set -gx TERMINAL $TERM

##################################
# PATH setup
##################################

fish_add_path $FISH_CONFIG_DIR/conf.d/bin/
fish_add_path ~/.bun/bin

##################################
# functions / abbrs / settings
##################################

# profile editing helper functions
set -gx FISH_CONFIG_PATH (status filename)
set -gx FISH_CONFIG_DIR (status dirname)
abbr reload_profile "source $FISH_CONFIG_PATH"

abbr del 'rm -vi'
abbr lc 'wc -l'

abbr ps procs
abbr pst procs --tree
abbr psmem 'ps auxf | sort -nr -k 4 | less'
abbr pscpu 'ps auxf | sort -nr -k 3 | less'
abbr psmem10 'ps auxf | sort -nr -k 4 | head -10'
abbr pscpu10 'ps auxf | sort -nr -k 3 | head -10'

abbr rg 'rg -S'
abbr rgl 'rg -C3'
abbr rge 'rg -Suu'
abbr fde 'fd -uu'

# pueue is really cool
abbr pu pueue
abbr pusts pueue status

# yadm helper abbreviations
abbr yad yadm
abbr yadd 'yadm add'
#abbr yaddi 'yadm addi'
abbr yads 'yadm status'
abbr yadf 'yadm fetch'
#abbr yadi yadm enter verco
abbr yaddconfigs yadm add --update ~/.config/
abbr yaddinstall yadm add ~/install-system.sh/
abbr yaddupdate yadm add --update ~

alias yalo 'yadm enter git forgit log'
alias yadf 'yadm enter git forgit diff'
alias yadd 'yadm enter git forgit add'
alias yarh 'yadm enter git forgit reset_head'
alias yai 'yadm enter git forgit ignore'
alias yacf 'yadm enter git forgit checkout_file'
alias yacb 'yadm enter git forgit checkout_branch'
alias yabd 'yadm enter git forgit branch_delete'
alias yact 'yadm enter git forgit checkout_tag'
alias yaco 'yadm enter git forgit checkout_commit'
alias yarc 'yadm enter git forgit revert_commit'
alias yaclean 'yadm enter git forgit clean'
alias yass 'yadm enter git forgit stash_show'
alias yasp 'yadm enter git forgit stash_push'
alias yacp 'yadm enter git forgit cherry_pick'
alias yarb 'yadm enter git forgit rebase'
alias yabl 'yadm enter git forgit blame'
alias yafu 'yadm enter git forgit fixup'

# ghcup-env
set -q GHCUP_INSTALL_BASE_PREFIX[1]; or set GHCUP_INSTALL_BASE_PREFIX $HOME
test -f ~/.ghcup/env
and fish_add_path ~/.cabal/bin ~/.ghcup/bin

# super short cargo abbreviations
abbr cg cargo
abbr cgcl "cargo clean"
abbr cgr "cargo r"
abbr cgrr "cargo r --release"
abbr cgc "cargo check"
abbr cgt "cargo test"
abbr cgb "cargo build"
abbr cgbr "cargo build --release"
abbr cgbe "cargo bench"
abbr cgwc "cargo watch -x check --clear"
abbr BT "RUST_BACKTRACE=1"
# set -gx CARGO_BUILD_TARGET x86_64-unknown-linux-musl

abbr watchbuild "watchexec -cw . -i build --"

# super short zig abbreviations
abbr zib "zig build"
abbr zir "zig run"
abbr zit "zig test"
abbr zif "zig fmt"
abbr zitc "zig translate-c"
abbr zcc "zig cc"
abbr zc++ "zig c++"
abbr ziinit "zig init-exe"

abbr py python

# lsd abbreviations
if type -q lsd
    abbr -g l "lsd -AF"
    abbr -g lsc "lsd -A --color always --icon always"
    abbr -g ls "lsd -A"
    abbr -g lr "lsd -AR --depth 2"
    abbr -g ll "lsd -al"
    abbr -g lt "lsd --tree -A"
    abbr -g ltd "lsd --tree -A --depth"
    abbr -g la "lsd -al"
else
    # TODO: Backup pretty ls abbrs
end
# zoxide fzf stuff?
alias zf=__fzf_search_current_dir
abbr fz 'fzf --preview=\'v {}\''
#abbr zhome 'z ~ && z (__fzf_search_current_dir)'
abbr z- 'z -'
type -q zoxide
and abbr -g cd z
type -q _kn
and abbr -g cd kn
and abbr -g / kn

# apt abbreviations
if type -q nala
    abbr apt nala
    set apt_prefix nala
else
    set apt_prefix apt
end
abbr apti "sudo $apt_prefix install"
abbr apty "sudo $apt_prefix install -y"
abbr apts "$apt_prefix search"
abbr aptr "sudo $apt_prefix remove"
abbr aptu "sudo $apt_prefix update"
abbr aptur "sudo $apt_prefix upgrade"
abbr aptou "sudo $apt_prefix update && sudo $apt_prefix --only-upgrade install "
abbr aptar "sudo $apt_prefix autoremove"
abbr aptli "$apt_prefix list --installed"
abbr aptsi "$apt_prefix list --installed | fzf"

if type -q pacstall
    abbr pac pacstall
    abbr paci pacstall -I
    abbr pacr pacstall -R
    abbr pacs pacstall -S
    abbr paca pacstall -A
    abbr pacu pacstall -U
    abbr pacur pacstall -Up
end

# mkdir helpers
# make all directories and create the file
abbr mkd "mkdir -p"

abbr justc "just --choose"
abbr justl "just --list"

# define some variables for CMAKE
abbr cmake-zig "cmake -DCMAKE_C_COMPILER=zig\ cc -DCMAKE_CXX_COMPILER=zig\ c++ -S . -B build"
set -q CMAKE_GENERATOR; or set -gx CMAKE_GENERATOR Ninja
set -q CMAKE_BUILD_TYPE; or set -gx CMAKE_BUILD_TYPE Release
set -q CMAKE_EXPORT_COMPILE_COMMANDS; or set -gx CMAKE_EXPORT_COMPILE_COMMANDS ON
# if type -q mold
#     set -q LDFLAGS; or set -gx LDFLAGS "-fuse-ld=mold"
# else
#     set -q LDFLAGS; or set -gx LDFLAGS "-fuse-ld=lld"
# end
set -q MAKEFLAGS; or set -gx MAKEFLAGS -j (nproc)
set -q JULIA_NUM_THREADS; or set -gx JULIA_NUM_THREADS (nproc)
set -q ZST_NBTHREADS; or set -gx ZST_NBTHREADS 0
set -q ZST_CLEVEL; or set -gx ZST_CLEVEL 1

abbr echov 'set --show'

# set -gx EDITOR nvim #kak
set -gx EDITOR nvim
set -gx GUI_EDITOR (which neovide || echo "")
set -gx VISUAL $EDITOR
#set -gx PAGER nvim
# set -gx NVIM_APPNAME lazynvim
if type -q nvim
    abbr -e nvim
    abbr -g vim nvim
    abbr -g nvi nvim
    abbr -g vi nvim
    abbr -g vr command nvr --remote
    abbr -g vrt command nvr --remote-tab
    abbr -g vrw command nvr --remote-wait
    abbr -g vrtw command nvr --remote-tab-wait
end

# so many spotify-tui abbreviations
set -gx SPT_FORMAT '%f %s %p : %t - %a (%b) - %v% - playing on %d'
abbr sptnext " spt playback --next -f '$SPT_FORMAT'"
abbr sptn " spt playback --next -f '$SPT_FORMAT'"
abbr sptprev " spt playback --previous -f '$SPT_FORMAT'"
abbr sptpb " spt playback -f '$SPT_FORMAT'"
abbr sptplay " spt playback --toggle -f '$SPT_FORMAT'"
abbr sptp " spt playback --toggle -f '$SPT_FORMAT'"
abbr sptvol " spt playback -f '$SPT_FORMAT' --volume"
abbr sptlike " spt playback --like -f '$SPT_FORMAT'"
abbr sptf " spt search"
abbr sptfl " spt search --playlists"
abbr sptfa " spt search --artists"
abbr sptfal " spt search --albums"
abbr sptft " spt search --tracks"
abbr sptpl " spt play -f '$SPT_FORMAT' --playlist --name"
abbr sptpa " spt play -f '$SPT_FORMAT' --artist --name"
abbr sptpal " spt play -f '$SPT_FORMAT' --album --name"
abbr sptpt " spt play -f '$SPT_FORMAT' --track --name"

# Reindex (indexa) if is-interactive
# if type -q ix
#     status --is-interactive; and ix -u &>/dev/null &
# end
set -g fish_key_bindings fish_vi_key_bindings

# pueue is really cool
abbr pu pueue
abbr pusts pueue status

# abbr g git
# # Alias all git aliases
# for al in (git config -l | grep '^alias\.' | cut -d'=' -f1 | cut -d'.' -f2)
#     abbr g$al "git $al"
# end
# abbr gdiff git diff
abbr addup 'git add -u'
abbr addall 'git add .'
abbr branch 'git branch'
abbr checkout 'git checkout'
abbr clone 'git clone'
abbr commit 'git commit -m'
abbr fetch 'git fetch'
abbr pull 'git pull origin'
abbr push 'git push origin'
abbr tag 'git tag'
abbr newtag 'git tag -a'
abbr gits 'git s'
abbr gitf 'git f'

abbr yta-aac "youtube-dl --extract-audio --audio-format aac "
abbr yta-best "youtube-dl --extract-audio --audio-format best "
abbr yta-flac "youtube-dl --extract-audio --audio-format flac "
abbr yta-m4a "youtube-dl --extract-audio --audio-format m4a "
abbr yta-mp3 "youtube-dl --extract-audio --audio-format mp3 "
abbr yta-opus "youtube-dl --extract-audio --audio-format opus "
abbr yta-vorbis "youtube-dl --extract-audio --audio-format vorbis "
abbr yta-wav "youtube-dl --extract-audio --audio-format wav "
abbr ytv-best "youtube-dl -f bestvideo+bestaudio "

abbr tarz 'tar --zstd'

abbr syctl 'systemctl --user'
abbr ssyctl 'sudo systemctl'

if test "$TERM" = alacritty
    abbr itty alacritty &>/dev/null &
else if test "$TERM" = xterm-kitty
    abbr itty kitty &>/dev/null &
    abbr klayout kitty @ goto-layout
    abbr knew kitty @ launch
    abbr kls 'kitty @ ls | jless'
end

abbr . source
abbr :q exit
abbr :qa exit
abbr :wq exit
abbr ZZ exit

abbr copy wl-copy
abbr paste wl-paste

abbr flathub flatpak install --or-update flathub
abbr remake 'make clean && make'


ulimit -Sn (ulimit -Hn)

##################################
# Run other configs
##################################

for file in $FISH_CONFIG_PATH.d/*.fish
    source $file
end
