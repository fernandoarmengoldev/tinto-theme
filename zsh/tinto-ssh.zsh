# Tinto over SSH: colours are drawn by the terminal on the machine you connect from.
# Add this to the server's ~/.zshrc: on SSH login it sends the Tinto palette to your
# terminal (OSC 4/10/11/12) and asks it to restore its own palette on exit.
if [[ -n $SSH_CONNECTION && -o interactive && -t 1 && $TERM != linux && -z $TMUX ]]; then
    _tinto=(2c2022 c5616d a99889 c9a25e 7d8a96 af83a2 c07a4f c9bfba
            5e4c4e c47882 b8ada3 ddb978 97a4b0 bc9eb4 d4936a ece4df)
    for i in {1..16}; do printf '\e]4;%d;#%s\a' $((i-1)) $_tinto[i]; done
    printf '\e]10;#ddd2cc\a\e]11;#1f1417\a\e]12;#c47882\a'
    unset _tinto i
    zshexit() { printf '\e]104\a\e]110\a\e]111\a\e]112\a'; }
fi
