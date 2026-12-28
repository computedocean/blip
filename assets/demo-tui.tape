# Hero TUI recording + static hero PNG screenshot for v0.12.0.
# Showcases: live adaptive speed test, LIVE QUALITY sticky header card,
# [T] header cycle (Live -> Health -> Latency -> Speed), and [Enter] Run Details
# (Speed Range, Streams, Dual-Stack IPv4/IPv6, App Readiness, Note).
# Run via ./assets/record.sh (always runs in --privacy mode).

Output assets/demo-tui.gif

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
Set TypingSpeed 35ms
Set PlaybackSpeed 1.5

Hide
Type 'export PATH="$PWD/target/release:$PATH"'
Enter
Type "blip --privacy --theme default --duration 4 --db assets/demo.db --no-update-check"
Enter
Sleep 2.2s
Show

Sleep 1.2s

# Run a live adaptive speed test (4s/phase) showing live equalizer, LIVE QUALITY header & pinned row.
Type "r"
Sleep 14s

# Capture the static v0.12.0 hero PNG once Run #10 completes with LIVE QUALITY sticky card.
Screenshot assets/demo-tui.png
Sleep 1.6s

# Cycle header card [T]: Live Quality -> Link Health -> Latency -> Speed -> Live Quality.
Type "t"
Sleep 1.5s
Type "t"
Sleep 1.5s
Type "t"
Sleep 1.5s

# Open fixed-width Run Details modal (Speed Range, Streams, Dual-Stack IP, App Readiness, Note).
Enter
Sleep 3.5s
Escape
Sleep 800ms

Hide
Type "q"
Sleep 300ms
