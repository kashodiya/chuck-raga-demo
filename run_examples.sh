
#!/bin/bash

# Script to run all ChucK examples

echo "Indian Classical Music with ChucK - Examples Runner"
echo "=================================================="
echo ""

# Function to run a ChucK script
run_chuck_script() {
    echo "Running $1..."
    echo "Press Ctrl+C to stop and move to the next example"
    echo ""
    chuck "$1"
    echo ""
    echo "Finished playing $1"
    echo "------------------------"
    echo ""
    sleep 2
}

# Check if ChucK is installed
if ! command -v chuck &> /dev/null; then
    echo "ChucK is not installed. Please install it first."
    echo "On Debian/Ubuntu: sudo apt-get install chuck"
    echo "On macOS with Homebrew: brew install chuck"
    exit 1
fi

# Display available examples
echo "Available examples:"
echo "1. Basic Aaroh and Avaroh (indian_classical.ck)"
echo "2. Alap in Raga Yaman (indian_classical_alap.ck)"
echo "3. Raga Bhairav Composition (bhairav_composition.ck)"
echo "4. Run all examples sequentially"
echo "q. Quit"
echo ""

# Ask user which example to run
read -p "Enter your choice (1-4 or q): " choice

case $choice in
    1)
        run_chuck_script "indian_classical.ck"
        ;;
    2)
        run_chuck_script "indian_classical_alap.ck"
        ;;
    3)
        run_chuck_script "bhairav_composition.ck"
        ;;
    4)
        run_chuck_script "indian_classical.ck"
        run_chuck_script "indian_classical_alap.ck"
        run_chuck_script "bhairav_composition.ck"
        ;;
    q)
        echo "Exiting..."
        exit 0
        ;;
    *)
        echo "Invalid choice. Exiting..."
        exit 1
        ;;
esac

echo "Thank you for exploring Indian Classical Music with ChucK!"
