# Records combined v0.12.0 headless CLI & scriptable output formats:
# pretty --cli (with --note, Speed Range, Streams, BLIP SUMMARY), --simple, --history --md, and --json.
# Run via ./assets/record.sh (always uses --privacy so zero real IP/ISP leaks).

Output assets/demo-cli.gif

Set Shell "bash"
Set FontFamily "JetBrainsMono Nerd Font"
Set FontSize 13
Set Framerate 20
Set Width 1460
Set Height 820
Set Padding 14
Set Margin 14
Set MarginFill "#0b0e14"
Set BorderRadius 12
Set WindowBar Colorful
Set WindowBarSize 36
Set Theme { "name": "blip-dark", "background": "#131722", "foreground": "#d0d0d0", "cursor": "#5fafd7", "black": "#1d2230", "red": "#d78787", "green": "#87d787", "yellow": "#d7af5f", "blue": "#5fafd7", "magenta": "#af87d7", "cyan": "#7dcfff", "white": "#d0d0d0", "brightBlack": "#565f89", "brightRed": "#e09a9a", "brightGreen": "#9be09b", "brightYellow": "#e0be78", "brightBlue": "#7dcfff", "brightMagenta": "#c2a1e3", "brightCyan": "#9adfff", "brightWhite": "#e4e4e4" }
Set TypingSpeed 28ms
Set PlaybackSpeed 1.75

Hide
Type 'export PATH="$PWD/target/release:$PATH" PS1="❯ " && clear'
Enter
Sleep 400ms
Show

# 1. Pretty --cli with run note, Speed Range, Streams, and BLIP SUMMARY
Type 'blip --cli --duration 4 --privacy --note "CI sanity check" --no-save --no-update-check'
Enter
Sleep 20s
Sleep 3s

# 2. Markdown history table export + scriptable --simple and --json outputs
Type "clear"
Enter
Sleep 300ms
Type "blip --history 5 --md --privacy --db assets/demo.db"
Enter
Sleep 3.5s

Type "blip --cli --simple --duration 3 --privacy --no-save --no-update-check"
Enter
Sleep 17s
Sleep 2s

Type "blip --cli --json --duration 3 --privacy --no-save --no-update-check | head -n 20"
Enter
Sleep 17s
Sleep 3.5s
