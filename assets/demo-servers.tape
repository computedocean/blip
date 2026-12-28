# Records the v0.12.0 [G] Server Picker & Ed25519-verified global registry.
# Showcases: Link capacity tiers (Anycast/10G/25G), live background RTT probes,
# [o] sort by RTT, [/] filter, [*] pin favorite, and instant server switching.

Output assets/demo-servers.gif

Set Shell "bash"
Set FontFamily "JetBrainsMono Nerd Font"
Set FontSize 14
Set Framerate 20
Set Width 1320
Set Height 790
Set Padding 14
Set Margin 16
Set MarginFill "#0b0e14"
Set BorderRadius 12
Set WindowBar Colorful
Set WindowBarSize 36
Set Theme { "name": "blip-dark", "background": "#131722", "foreground": "#d0d0d0", "cursor": "#5fafd7", "black": "#1d2230", "red": "#d78787", "green": "#87d787", "yellow": "#d7af5f", "blue": "#5fafd7", "magenta": "#af87d7", "cyan": "#7dcfff", "white": "#d0d0d0", "brightBlack": "#565f89", "brightRed": "#e09a9a", "brightGreen": "#9be09b", "brightYellow": "#e0be78", "brightBlue": "#7dcfff", "brightMagenta": "#c2a1e3", "brightCyan": "#9adfff", "brightWhite": "#e4e4e4" }
Set TypingSpeed 60ms
Set PlaybackSpeed 1.15

Hide
Type 'export PATH="$PWD/target/release:$PATH"'
Enter
Type "blip --privacy --theme default --db assets/demo.db --no-update-check"
Enter
Sleep 2.5s
Show

Sleep 600ms

# Open [G] Server Picker — live background RTT probes populate automatically
Type "g"
Sleep 3.2s

# Sort by RTT ascending ([o])
Type "o"
Sleep 1.8s

# Filter to Hetzner 10G nodes
Type "/"
Sleep 300ms
Type "hetz"
Sleep 900ms
Enter
Sleep 700ms

# Pin top Hetzner 10G node ([*]) and select it ([Enter])
Type "*"
Sleep 1.3s
Enter
Sleep 1.8s

Hide
Type "q"
Sleep 200ms
