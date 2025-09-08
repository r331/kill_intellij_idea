# IntelliJ IDEA Process Terminator

A simple Bash script to find and gracefully terminate IntelliJ IDEA processes on macOS and Linux systems. Useful for force-quitting stubborn IDE sessions without manual intervention.

## Features

- Searches for common IntelliJ process patterns (e.g., `idea`, `IntelliJ IDEA`, `java.*idea`).
- Attempts a graceful shutdown with `SIGTERM` first, followed by force-kill (`SIGKILL`) if needed.
- Includes special handling for macOS using `osascript` to quit the application gracefully.
- Performs a final check to verify all processes are terminated, with warnings if any remain.
- Cross-platform compatibility (macOS and Linux).

## Usage

1. Make the script executable:
   ```bash
   chmod +x kill-intellij.sh
   ```

2. Run the script:
   ```bash
   ./kill-intellij.sh
   ```

The script will output progress messages, including any PIDs found and killed, and a summary at the end.

## How It Works

- **Process Detection**: Uses `pgrep -f` to match process names and patterns from a predefined array.
- **Graceful Kill**: Sends `SIGTERM` to each matching PID and waits 2 seconds to check if it's still running. If so, sends `SIGKILL`.
- **macOS Specifics**: Attempts to quit the "IntelliJ IDEA" application via AppleScript (`osascript`), then falls back to `pkill`.
- **Final Verification**: Re-scans for any remaining processes matching "idea" or "IntelliJ" and lists them if found.

## Requirements

- Bash shell (default on most Unix-like systems).
- Standard tools: `pgrep`, `pkill`, `kill`, `ps`, `sleep`.
- On macOS: `osascript` (built-in).

**Note**: Run as a regular user; no sudo required unless processes are owned by root (not typical for user-launched IDEs). Always save your work before running, as this forcefully terminates processes.

## License

MIT License. Feel free to modify and distribute.
