# Clipboard bar widget for Omarchy

A bar button that opens the Omarchy clipboard history panel (`omarchy.clipboard`)
from the status bar — the same panel summoned by `SUPER + CTRL + V`. Click it to
view, paste, copy, or remove your recent clipboard entries without leaving the
bar.

## Install

```bash
omarchy plugin add https://github.com/tulgara/omarchy-clipboard-bar-widget --enable
omarchy bar move solo.clipboard --section right
```

Enabling it puts a clipboard icon on the bar. Move it with `omarchy bar move`
or take it off the bar and bind a key instead.

## Use

Click the bar icon, or bind a key to:

```bash
omarchy-shell shell toggle solo.clipboard '{}'
```

For example, in `~/.config/hypr/bindings.lua`:

```lua
o.bind("SUPER + ALT + C", "Clipboard", "omarchy-shell shell toggle solo.clipboard '{}'")
```

## Remove

```bash
omarchy plugin remove solo.clipboard
```

## License

MIT
