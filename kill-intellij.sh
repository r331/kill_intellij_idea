#!/bin/bash

# Script to find and kill IntelliJ IDEA processes
# Works on macOS and Linux

echo "Searching for IntelliJ IDEA processes..."

# Array of common IntelliJ process names
INTELLIJ_PROCESSES=(
    "idea"
    "IntelliJ IDEA"
    "intellij"
    "java.*idea"
    "jetbrains-toolbox"
)

# Function to kill processes by name
kill_processes() {
    local process_name="$1"
    local pids=$(pgrep -f "$process_name" 2>/dev/null)

    if [ -n "$pids" ]; then
        echo "Found $process_name processes with PIDs: $pids"
        for pid in $pids; do
            echo "Killing process $pid ($process_name)..."
            kill -TERM "$pid" 2>/dev/null

            # Wait a moment and check if process is still running
            sleep 2
            if kill -0 "$pid" 2>/dev/null; then
                echo "Process $pid still running, force killing..."
                kill -KILL "$pid" 2>/dev/null
            fi
        done
    fi
}

# Kill IntelliJ processes
for process in "${INTELLIJ_PROCESSES[@]}"; do
    kill_processes "$process"
done

# Special handling for macOS applications
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "Checking for macOS IntelliJ applications..."

    # Try to quit IntelliJ IDEA gracefully using osascript
    osascript -e 'tell application "IntelliJ IDEA" to quit' 2>/dev/null

    # Kill any remaining IntelliJ processes on macOS
    pkill -f "IntelliJ IDEA" 2>/dev/null
    pkill -f "idea" 2>/dev/null
fi

# Final check
sleep 2
remaining_processes=$(pgrep -f "idea\|IntelliJ" 2>/dev/null)
if [ -n "$remaining_processes" ]; then
    echo "Warning: Some IntelliJ processes may still be running:"
    ps -p $remaining_processes -o pid,comm,args 2>/dev/null
else
    echo "All IntelliJ IDEA processes have been terminated."
fi

echo "Done."
