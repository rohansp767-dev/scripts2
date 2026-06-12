#!/bin/bash

echo "==============================="
echo "   ROS2 Simulation Setup"
echo "==============================="

# ─── Detect Ubuntu Version ───────────────────────────────
if [ -f /etc/os-release ]; then
    . /etc/os-release
    UBUNTU_VERSION=$VERSION_ID
else
    echo "Cannot detect OS. Exiting."
    exit 1
fi

# Set ROS2 distro based on Ubuntu version
if [ "$UBUNTU_VERSION" = "22.04" ]; then
    ROS_DISTRO="humble"
elif [ "$UBUNTU_VERSION" = "24.04" ]; then
    ROS_DISTRO="jazzy"
else
    echo "Unsupported Ubuntu version: $UBUNTU_VERSION"
    echo "Supported: 22.04 (humble) and 24.04 (jazzy)"
    exit 1
fi

echo "Ubuntu $UBUNTU_VERSION detected — installing ROS2 $ROS_DISTRO"
echo ""

# ─── System Update ───────────────────────────────────────
echo "--- Updating system ---"
sudo apt update && sudo apt upgrade -y

# ─── Add ROS2 Repository ─────────────────────────────────
echo "--- Adding ROS2 apt repository ---"
sudo apt install -y software-properties-common curl
sudo add-apt-repository universe -y
sudo curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key \
    -o /usr/share/keyrings/ros-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] \
    http://packages.ros.org/ros2/ubuntu $(. /etc/os-release && echo $UBUNTU_CODENAME) main" | \
    sudo tee /etc/apt/sources.list.d/ros2.list
sudo apt update

# ─── Install ROS2 Core ───────────────────────────────────
echo "--- Installing ROS2 $ROS_DISTRO desktop ---"
sudo apt install -y ros-$ROS_DISTRO-desktop

# ─── Install ROS2 Dev Tools ──────────────────────────────
echo "--- Installing ROS2 dev tools ---"
sudo apt install -y \
    python3-rosdep \
    python3-rosinstall \
    python3-rosinstall-generator \
    python3-wstool \
    python3-colcon-common-extensions \
    build-essential

# ─── Install Gazebo Simulation ───────────────────────────
echo "--- Installing Gazebo ---"
sudo apt install -y gazebo
sudo apt install -y ros-$ROS_DISTRO-gazebo-ros-pkgs

# ─── Install Navigation Stack ────────────────────────────
echo "--- Installing Navigation2 and extras ---"
sudo apt install -y \
    ros-$ROS_DISTRO-navigation2 \
    ros-$ROS_DISTRO-nav2-bringup \
    ros-$ROS_DISTRO-robot-state-publisher \
    ros-$ROS_DISTRO-joint-state-publisher \
    ros-$ROS_DISTRO-xacro \
    ros-$ROS_DISTRO-rviz2

# ─── Initialize rosdep ───────────────────────────────────
echo "--- Initializing rosdep ---"
sudo rosdep init
rosdep update

# ─── Setup Environment ───────────────────────────────────
echo "--- Setting up environment ---"
echo "source /opt/ros/$ROS_DISTRO/setup.bash" >> ~/.bashrc
source ~/.bashrc

# ─── Create ROS2 Workspace ───────────────────────────────
echo "--- Creating ROS2 workspace ---"
mkdir -p ~/ros2_ws/src
cd ~/ros2_ws
source /opt/ros/$ROS_DISTRO/setup.bash
colcon build
echo "source ~/ros2_ws/install/setup.bash" >> ~/.bashrc

echo ""
echo "==============================="
echo "   ROS2 Setup Complete!"
echo "==============================="
echo ""
echo "  ROS2 distro:    $ROS_DISTRO"
echo "  Workspace:      ~/ros2_ws"
echo "  Activate ROS2:  source /opt/ros/$ROS_DISTRO/setup.bash"
echo "  Launch Gazebo:  gazebo"
echo "  Launch RViz:    rviz2"
echo ""
echo "Restart terminal for all changes to take effect."
