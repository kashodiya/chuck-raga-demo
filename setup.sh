
#!/bin/bash

# Setup script for Indian Classical Music demonstration
# This script installs the necessary dependencies

echo "Setting up Indian Classical Music demonstration environment"
echo "=========================================================="

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Check for Python
if command_exists python3; then
    echo "✓ Python 3 is installed"
    PYTHON_CMD="python3"
elif command_exists python; then
    echo "✓ Python is installed"
    PYTHON_CMD="python"
else
    echo "✗ Python is not installed. Please install Python 3 and try again."
    exit 1
fi

# Check for pip
if command_exists pip3; then
    PIP_CMD="pip3"
elif command_exists pip; then
    PIP_CMD="pip"
else
    echo "✗ pip is not installed. Installing pip..."
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS
        echo "Please install pip using: easy_install pip"
        exit 1
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        # Linux
        echo "Please install pip using your package manager."
        echo "For example: sudo apt-get install python3-pip"
        exit 1
    else
        echo "Unknown operating system. Please install pip manually."
        exit 1
    fi
fi

# Install required Python packages
echo "Installing required Python packages..."
$PIP_CMD install synthesizer numpy

# Check for ChucK
if command_exists chuck; then
    echo "✓ ChucK is installed"
else
    echo "✗ ChucK is not installed."
    echo "If you want to run the ChucK examples, please install ChucK:"
    
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS
        echo "  For macOS: brew install chuck"
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        # Linux
        echo "  For Debian/Ubuntu: sudo apt-get install chuck"
        echo "  For Fedora: sudo dnf install chuck"
    else
        echo "  Please visit https://chuck.stanford.edu/ for installation instructions."
    fi
    
    echo ""
    echo "You can still run the Python simulator without ChucK."
fi

echo ""
echo "Setup complete! You can now run the demonstrations:"
echo "- For audio output: ./indian_classical_audio.py"
echo "- For simulation only: ./indian_classical_simulator.py"
echo "- For a guided experience: ./run_demo.sh"
echo ""
echo "Enjoy exploring Indian Classical Music!"

