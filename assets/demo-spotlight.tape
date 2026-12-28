# Records the v0.12.0 Spotlight universal search & command palette (Ctrl+K).
# Showcases: live background theme preview (reverts on Esc, saves on Enter while staying open),
# chained configuration tweaks, and jumping directly to a noted run's Details modal.

Output assets/demo-spotlight.gif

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

Sleep 800ms

# Open Spotlight via Ctrl+K (shows Quick Actions)
Ctrl+k
Sleep 1.2s

# Type "theme" and arrow through palettes to live-preview behind Spotlight!
Type "theme"
Sleep 800ms
Down
Sleep 800ms
Down
Sleep 800ms
Down
Sleep 800ms
Down
Sleep 800ms
Down
Sleep 800ms
Down
Sleep 800ms
Down
Sleep 900ms

# Save gruvbox — Spotlight stays open with ✓ confirmation so you can chain tweaks!
Enter
Sleep 1.4s

# Chain: clear query -> switch font weight -> stays open!
Ctrl+u
Sleep 400ms
Type "weight"
Sleep 700ms
Down
Sleep 500ms
Enter
Sleep 1.2s

# Chain: clear query -> jump directly to noted run with #fiber -> auto-closes into Run Details!
Ctrl+u
Sleep 400ms
Type "#fiber"
Sleep 1.1s
Enter
Sleep 2.5s

Hide
Escape
Sleep 200ms
Type "q"
Sleep 200ms
