# Tinto — optional: with zsh-syntax-highlighting, show valid commands in brass (ANSI yellow)
# so they stand apart from unknown commands (red). Put it after sourcing the plugin.
for _k in command builtin alias function precommand hashed-command suffix-alias global-alias reserved-word; do
    ZSH_HIGHLIGHT_STYLES[$_k]='fg=yellow'
done; unset _k
