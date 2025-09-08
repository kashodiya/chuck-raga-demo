
#!/bin/bash

# Indian Classical Music Demo Runner
# This script provides a simple interface to run the demos

echo "Indian Classical Music Demonstration"
echo "==================================="
echo ""

# Check if ChucK is installed
if command -v chuck &> /dev/null; then
    CHUCK_AVAILABLE=true
    echo "ChucK is installed. Audio demonstrations are available."
else
    CHUCK_AVAILABLE=false
    echo "ChucK is not installed. Using Python simulator for demonstrations."
fi

# Check if Python synthesizer is installed
if python -c "import synthesizer" &> /dev/null; then
    PYTHON_AUDIO_AVAILABLE=true
    echo "Python synthesizer is installed. Python audio demonstrations are available."
else
    PYTHON_AUDIO_AVAILABLE=false
    echo "Python synthesizer is not installed. Using silent simulator for demonstrations."
    echo "To enable audio, run: pip install synthesizer numpy"
fi

echo ""
echo "Available demonstrations:"
echo "1. Raga Bilawal (Similar to Western Major Scale)"
echo "2. Alap in Raga Yaman"
echo "3. Raga Bhairav Composition"
echo "4. Advanced Ragas with Pakads and Alap"
echo "5. Run all basic demonstrations"
echo "q. Quit"
echo ""

read -p "Enter your choice (1-5 or q): " choice

case $choice in
    1)
        if $CHUCK_AVAILABLE; then
            echo "Running ChucK script for Raga Bilawal..."
            chuck indian_classical.ck
        elif $PYTHON_AUDIO_AVAILABLE; then
            echo "Running Python audio script for Raga Bilawal..."
            python indian_classical_audio.py bilawal
        else
            echo "Running Python simulator for Raga Bilawal..."
            python indian_classical_demo.py bilawal
        fi
        ;;
    2)
        if $CHUCK_AVAILABLE; then
            echo "Running ChucK script for Raga Yaman..."
            chuck indian_classical_alap.ck
        elif $PYTHON_AUDIO_AVAILABLE; then
            echo "Running Python audio script for Raga Yaman..."
            python indian_classical_audio.py yaman
        else
            echo "Running Python simulator for Raga Yaman..."
            python indian_classical_demo.py yaman
        fi
        ;;
    3)
        if $CHUCK_AVAILABLE; then
            echo "Running ChucK script for Raga Bhairav..."
            chuck bhairav_composition.ck
        elif $PYTHON_AUDIO_AVAILABLE; then
            echo "Running Python audio script for Raga Bhairav..."
            python indian_classical_audio.py bhairav
        else
            echo "Running Python simulator for Raga Bhairav..."
            python indian_classical_demo.py bhairav
        fi
        ;;
    4)
        if $CHUCK_AVAILABLE; then
            echo "Running ChucK script for Advanced Ragas..."
            chuck advanced_ragas.ck
        elif $PYTHON_AUDIO_AVAILABLE; then
            echo "Running Python audio script for Advanced Ragas..."
            python advanced_ragas_audio.py
        else
            echo "Advanced ragas demonstration requires audio capabilities."
            echo "Please install ChucK or Python synthesizer to run this demo."
            echo "To install Python synthesizer: pip install synthesizer numpy"
        fi
        ;;
    5)
        if $CHUCK_AVAILABLE; then
            echo "Running all ChucK demonstrations..."
            echo "1. Raga Bilawal:"
            chuck indian_classical.ck
            echo "2. Raga Yaman:"
            chuck indian_classical_alap.ck
            echo "3. Raga Bhairav:"
            chuck bhairav_composition.ck
            echo "4. Advanced Ragas:"
            chuck advanced_ragas.ck
        elif $PYTHON_AUDIO_AVAILABLE; then
            echo "Running all Python audio demonstrations..."
            python indian_classical_audio.py all
            python advanced_ragas_audio.py
        else
            echo "Running all Python simulator demonstrations..."
            python indian_classical_demo.py all
            echo "Advanced ragas demonstration requires audio capabilities."
            echo "Please install ChucK or Python synthesizer to run this demo."
        fi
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

echo ""
echo "Demonstration complete!"
