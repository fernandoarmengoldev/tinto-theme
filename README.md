# Tinto

> *Tinto* — Spanish for red wine (*vino tinto*).

![Tinto in a terminal](assets/preview.svg)

A dark terminal colour scheme inspired by Nord's calm, low-glare style, poured in
red wine tones: a near-black background with a wine tint, wine red,
and sober accents in cork, copper, brass, plum and steel grey. Every foreground
colour is tuned to stay readable during long sessions.

It ships themes for **foot**, **kitty**, **alacritty**, **btop** and **fastfetch**, a
**starship** prompt that only uses ANSI colours (so it follows Tinto or any other
theme), and **zsh** snippets for syntax highlighting and for keeping Tinto when you
log in over SSH.

## Palette

![Tinto palette](assets/palette.svg)

| Role | Normal | Bright |
|---|---|---|
| Background / foreground | `#1f1417` | `#ddd2cc` |
| 0 black | `#2c2022` | `#5e4c4e` |
| 1 red — wine | `#c5616d` | `#c47882` |
| 2 green — cork | `#a99889` | `#b8ada3` |
| 3 yellow — brass | `#c9a25e` | `#ddb978` |
| 4 blue — steel | `#7d8a96` | `#97a4b0` |
| 5 magenta — plum | `#af83a2` | `#bc9eb4` |
| 6 cyan — copper | `#c07a4f` | `#d4936a` |
| 7 white | `#c9bfba` | `#ece4df` |
| Selection / cursor | `#722f37` | `#c47882` |

Sober tones: wine red alongside cork, copper, brass, plum and steel grey.
The "green" slot is cork on purpose, so nothing breaks the palette, and every accent
differs from the wine red in lightness, hue or saturation so `git diff`, `ripgrep` and
friends stay easy to read.
The classic wine red `#722f37` is used where it does not need to be read as text:
selection background and the selected row in btop. Every foreground colour (except the
intentionally dim grey used for hints) reaches at least 4.5:1 against the background.

## Installation

**foot**
```sh
mkdir -p ~/.config/foot/themes && cp foot/tinto.ini ~/.config/foot/themes/tinto
# in ~/.config/foot/foot.ini, [main] section:
#   include=~/.config/foot/themes/tinto
```

**kitty**
```sh
cp kitty/tinto.conf ~/.config/kitty/tinto.conf
echo 'include tinto.conf' >> ~/.config/kitty/kitty.conf
```

**alacritty**
```sh
cp alacritty/tinto.toml ~/.config/alacritty/tinto.toml
# in ~/.config/alacritty/alacritty.toml:
#   [general]
#   import = ["~/.config/alacritty/tinto.toml"]
```

**btop**
```sh
mkdir -p ~/.config/btop/themes && cp btop/tinto.theme ~/.config/btop/themes/
# in ~/.config/btop/btop.conf:  color_theme = "tinto"
```

**fastfetch**
```sh
mkdir -p ~/.config/fastfetch/themes && cp fastfetch/tinto.jsonc ~/.config/fastfetch/themes/
fastfetch -c ~/.config/fastfetch/themes/tinto.jsonc
```

**starship** (requires a [Nerd Font](https://www.nerdfonts.com/))
```sh
cp starship/starship.toml ~/.config/starship.toml
```

**zsh-syntax-highlighting** (optional) — add `zsh/tinto-highlight.zsh` to your `~/.zshrc`,
after the plugin is sourced, so valid commands show in brass and unknown ones in red.

**SSH** — copy the contents of `zsh/tinto-ssh.zsh` into the server's `~/.zshrc`.
Your local terminal must accept OSC 4/10/11 escape sequences (foot, kitty, alacritty,
WezTerm, GNOME Terminal and Konsole do). It is not applied inside tmux.

## See also

- [Musgo](https://github.com/fernandoarmengoldev/musgo-theme) — moss and forest tones
- [Miel](https://github.com/fernandoarmengoldev/miel-theme) — honey and amber tones

## License

[MIT](LICENSE)

Tinto is an independent project, not affiliated with Nord or Arctic Ice Studio.
