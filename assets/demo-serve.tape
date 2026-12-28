# Records the v0.12.0 self-hosted `blip --serve` side-by-side split-screen demo.
# Left pane: `blip --serve` live TUI monitor (port 5210, pairing code, sparklines, grouped/raw log).
# Right pane: `blip --server http://127.0.0.1:5210` client running a live loopback speed test.
# Uses an isolated tmux socket (`-L blipdemo -f /dev/null`) and --privacy; zero real IP/ISP exposed.

Output assets/demo-serve.gif

Set Shell "bash"
Set FontFamily "JetBrainsMono Nerd Font"
Set FontSize 13
Set Framerate 20
Set Width 1480
Set Height 820
Set Padding 12
Set Margin 14
Set MarginFill "#0b0e14"
Set BorderRadius 12
Set WindowBar Colorful
Set WindowBarSize 36
Set Theme { "name": "blip-dark", "background": "#131722", "foreground": "#d0d0d0", "cursor": "#5fafd7", "black": "#1d2230", "red": "#d78787", "green": "#87d787", "yellow": "#d7af5f", "blue": "#5fafd7", "magenta": "#af87d7", "cyan": "#7dcfff", "white": "#d0d0d0", "brightBlack": "#565f89", "brightRed": "#e09a9a", "brightGreen": "#9be09b", "brightYellow": "#e0be78", "brightBlue": "#7dcfff", "brightMagenta": "#c2a1e3", "brightCyan": "#9adfff", "brightWhite": "#e4e4e4" }
Set TypingSpeed 25ms
Set PlaybackSpeed 1.4

Hide
Type 'export PATH="$PWD/target/release:$PATH"'
Enter
Type 'rm -f /tmp/blip-serve-demo.db && tmux -L blipdemo kill-server 2>/dev/null || true'
Enter
Sleep 300ms
# Launch isolated side-by-side tmux session (-f /dev/null ignores user tmux.conf)
Type 'tmux -L blipdemo -f /dev/null new-session -d -s demo -x 186 -y 42 "blip --serve --port 5210 --token B7K4"'
Enter
Sleep 600ms
Type 'tmux -L blipdemo set -g status off \; set -g pane-border-style fg=colour238 \; set -g pane-active-border-style fg=colour74'
Enter
Type 'tmux -L blipdemo split-window -h -t demo:0.0 "blip --server http://127.0.0.1:5210 --token B7K4 --duration 4 --privacy --db /tmp/blip-serve-demo.db --no-update-check"'
Enter
Type 'tmux -L blipdemo select-pane -t demo:0.1 && tmux -L blipdemo attach -t demo'
Enter
Sleep 2.5s
Show

Sleep 1s

# Trigger live loopback speed test on right client pane -> both panes animate simultaneously!
Type "r"
Sleep 12s

# Switch focus to left server pane and toggle Grouped -> Raw request log ([V])
Ctrl+b
Type "o"
Sleep 700ms
Type "v"
Sleep 1.8s
Type "v"
Sleep 1.4s

Hide
Type "q"
Sleep 300ms
Ctrl+b
Type "o"
Sleep 200ms
Type "q"
Sleep 300ms
Type 'tmux -L blipdemo kill-server 2>/dev/null || true; rm -f /tmp/blip-serve-demo.db'
Enter
Sleep 200ms
