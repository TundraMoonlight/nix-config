set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx TERMINAL kitty
set -gx fish_greeting ""
set -gx SUDO_PROMPT "
sudo "(set_color --bold '#E87536')'·'(set_color normal)" password: "

fish_add_path ~/.config/spicetify

starship init fish | source
zoxide init fish --cmd cd | source
