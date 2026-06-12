#!/bin/bash

echo "==============================="
echo "       System Setup Script"
echo "==============================="

# ─── Detect OS ───────────────────────────────────────────
if [ -f /etc/os-release ]; then
    . /etc/os-release
    export OS=$ID
    export VERSION=$VERSION_ID
else
    echo "Cannot detect OS. Exiting."
    exit 1
fi

echo "Detected OS: $OS $VERSION"
echo ""

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ─── Task Selection Menu ─────────────────────────────────
echo "==============================="
echo "  What will you use this PC for?"
echo "==============================="
echo ""
echo "  1) Camera"
echo "  2) Sensor"
echo "  3) DevOps"
echo "  4) Development"
echo "  5) General Desktop"
echo "  6) ROS2 Setup"
echo ""
read -p "Enter your choice (1-6): " task_choice

case $task_choice in
    1) TASK="Camera"    ; echo "Selected: Camera" ;;
    2) TASK="Sensor" ; echo "Selected: Sensor developement" ;;
    3) TASK="devops"    ; echo "Selected: DevOps / Server" ;;
    4) TASK="dev"   ; echo "Selected: Development" ;;
    5) TASK="desktop"   ; echo "Selected: General Desktop" ;;
    6) TASK="ros2_setup" ; echo "Selected: Ros2 Download pack" ;;
    *) echo "Invalid choice. Defaulting to General Desktop." ; TASK="desktop" ;;

esac

echo ""
export TASK

# ─── Run Common Modules (everyone gets these) ────────────
echo "--- Running common setup ---"
bash "$SCRIPT_DIR/modules/system.sh"
bash "$SCRIPT_DIR/modules/cleanup.sh"
bash "$SCRIPT_DIR/modules/python.sh"
bash "$SCRIPT_DIR/modules/node.sh"
bash "$SCRIPT_DIR/modules/apps.sh"
bash "$SCRIPT_DIR/modules/ssh.sh"
bash "$SCRIPT_DIR/modules/git.sh"
bash "$SCRIPT_DIR/modules/repos.sh"

# ─── Run Task Specific Module ────────────────────────────
echo ""
echo "--- Running task specific setup: $TASK ---"
bash "$SCRIPT_DIR/tasks/$TASK.sh"

echo ""
echo "==============================="
echo "        Setup Complete!"
echo "==============================="
echo ""
echo "  Task:        $TASK"
echo "  Python env:  source ~/environments/base/bin/activate"
echo "  Projects:    ~/projects"
echo "  Cursor:      run 'cursor' in terminal"
echo "  Sublime:     run 'subl' in terminal"
echo "  SSH IP:      run 'ip a' to check"
