# Records v0.12.0 TUI workflow features:
# 1. [N] Redesigned Run Note modal (accent rail + cursor editing)
# 2. [E] Export Preview rendered Markdown table + [R] Raw GFM toggle
# 3. [?] Help & Guide in-place tab-scoped fuzzy filter (/blt + Tab across tabs)

Output assets/demo-workflow.gif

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
Set TypingSpeed 55ms
Set PlaybackSpeed 1.15

Hide
Type 'export PATH="$PWD/target/release:$PATH"'
Enter
Type "blip --privacy --theme default --db assets/demo.db --no-update-check"
Enter
Sleep 2s
Show

Sleep 700ms

# 1. [N] Redesigned Note editor modal
Type "n"
Sleep 1.1s
Ctrl+u
Sleep 300ms
Type "Cat6a Ethernet verified - 0% loss"
Sleep 900ms
Enter
Sleep 1.2s

# 2. [E] Export Preview -> Markdown rendered visually by default -> [R] Raw GFM toggle
Type "e"
Sleep 800ms
Type "2"
Sleep 600ms
Type "m"
Sleep 2.2s
Type "r"
Sleep 1.6s
Type "r"
Sleep 1.1s
Escape
Sleep 500ms

# 3. [?] Help & Guide -> /blt in-place tab-scoped filter with live tab counts
Type "?"
Sleep 1s
Type "/blt"
Sleep 1.4s
Tab
Sleep 1.6s
Tab
Sleep 1.6s

Hide
Escape
Sleep 200ms
Escape
Sleep 200ms
Type "q"
Sleep 200ms
