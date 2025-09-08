
#!/usr/bin/env python3

"""
Indian Classical Music with Audio Output

This script demonstrates Indian classical music concepts with actual audio output
using the synthesizer library. It should work on Mac computers with Python installed.

Requirements:
- pip install synthesizer
- pip install numpy
"""

import time
import sys
import numpy as np

try:
    from synthesizer import Player, Synthesizer, Waveform
except ImportError:
    print("Error: Required libraries not found.")
    print("Please install them using: pip install synthesizer numpy")
    sys.exit(1)

# Create player and synthesizer
player = Player()
player.open_stream()
synthesizer = Synthesizer(osc1_waveform=Waveform.sine, osc1_volume=1.0, use_osc2=False)

# Define the frequencies for Indian classical notes (Sa, Re, Ga, Ma, Pa, Dha, Ni, Sa)
# Based on middle C (C4) as Sa
notes = [
    261.63,  # Sa (C4)
    293.66,  # Re (D4)
    329.63,  # Ga (E4)
    349.23,  # Ma (F4)
    392.00,  # Pa (G4)
    440.00,  # Dha (A4)
    493.88,  # Ni (B4)
    523.25   # Sa (C5)
]

# Indian note names
note_names = ["Sa", "Re", "Ga", "Ma", "Pa", "Dha", "Ni", "Sa"]

# Define the frequencies for Raga Yaman
# Yaman uses Sa Re Ga Ma# Pa Dha Ni Sa (where Ma# is sharp Ma)
yaman_notes = [
    261.63,  # Sa (C4)
    293.66,  # Re (D4)
    329.63,  # Ga (E4)
    370.00,  # Ma# (F#4)
    392.00,  # Pa (G4)
    440.00,  # Dha (A4)
    493.88,  # Ni (B4)
    523.25   # Sa (C5)
]

yaman_note_names = ["Sa", "Re", "Ga", "Ma#", "Pa", "Dha", "Ni", "Sa"]

# Define the frequencies for Raga Bhairav
# Bhairav uses Sa Reb Ga Ma Pa Dhab Ni Sa (where Reb and Dhab are flat)
bhairav_notes = [
    261.63,  # Sa (C4)
    277.18,  # Reb (Db4) - flat Re
    329.63,  # Ga (E4)
    349.23,  # Ma (F4)
    392.00,  # Pa (G4)
    415.30,  # Dhab (Ab4) - flat Dha
    493.88,  # Ni (B4)
    523.25   # Sa (C5)
]

bhairav_note_names = ["Sa", "Reb", "Ga", "Ma", "Pa", "Dhab", "Ni", "Sa"]

def play_note(freq, name, duration):
    """Play a note with actual audio output"""
    print(f"Playing note: {name} at frequency: {freq:.2f} Hz")
    
    # Generate audio and play it
    wave = synthesizer.generate_constant_wave(freq, duration)
    player.play_wave(wave)
    
    # Small gap between notes
    time.sleep(0.1)

def play_sequence(freqs, names, note_length):
    """Play a sequence of notes with audio"""
    for i in range(len(freqs)):
        play_note(freqs[i], names[i], note_length)

def demonstrate_bilawal():
    """Demonstrate Raga Bilawal (similar to Western major scale)"""
    print("\n=== Indian Classical Aaroh (Ascending Scale) in Raga Bilawal ===")
    
    # Play Aaroh (ascending scale)
    play_sequence(notes, note_names, 0.5)
    
    # Wait a bit
    time.sleep(1)
    
    print("\n=== Indian Classical Avaroh (Descending Scale) in Raga Bilawal ===")
    
    # Create avaroh (descending scale) by reversing the notes array
    avaroh = notes[::-1]
    avaroh_names = note_names[::-1]
    
    # Play Avaroh (descending scale)
    play_sequence(avaroh, avaroh_names, 0.5)
    
    print("\n=== Finished playing Aaroh and Avaroh in Raga Bilawal ===")

def demonstrate_yaman():
    """Demonstrate Raga Yaman"""
    print("\n=== Playing Alap in Raga Yaman ===")
    
    # Create a melodic pattern typical of an alap in Raga Yaman
    melody = [
        yaman_notes[0], yaman_notes[0], yaman_notes[1], yaman_notes[2], 
        yaman_notes[2], yaman_notes[3], yaman_notes[4], yaman_notes[5], 
        yaman_notes[6], yaman_notes[7], yaman_notes[7]
    ]
    
    melody_names = [
        yaman_note_names[0], yaman_note_names[0], yaman_note_names[1], yaman_note_names[2], 
        yaman_note_names[2], yaman_note_names[3], yaman_note_names[4], yaman_note_names[5], 
        yaman_note_names[6], yaman_note_names[7], yaman_note_names[7]
    ]
    
    durations = [0.8, 0.4, 0.3, 0.8, 0.4, 0.8, 0.8, 0.3, 0.3, 0.8, 1.0]
    
    # Play the alap
    for i in range(len(melody)):
        play_note(melody[i], melody_names[i], durations[i])
    
    print("\n=== Finished playing Alap in Raga Yaman ===")

def demonstrate_bhairav():
    """Demonstrate Raga Bhairav"""
    print("\n=== Playing Raga Bhairav - Aaroh (Ascending Scale) ===")
    
    # Play Aaroh (ascending scale)
    play_sequence(bhairav_notes, bhairav_note_names, 0.4)
    
    # Wait a bit
    time.sleep(1)
    
    print("\n=== Playing Raga Bhairav - Avaroh (Descending Scale) ===")
    
    # Create avaroh (descending scale)
    avaroh = bhairav_notes[::-1]
    avaroh_names = bhairav_note_names[::-1]
    
    # Play Avaroh (descending scale)
    play_sequence(avaroh, avaroh_names, 0.4)
    
    # Wait a bit
    time.sleep(1)
    
    print("\n=== Playing a simple composition in Raga Bhairav ===")
    
    # Create a simple composition in Raga Bhairav
    # Sa Reb Sa Ni Sa - Ga Ma Ga Re Sa - Ni Sa Reb Ga Ma - Pa Dhab Pa Ma Ga - Sa
    composition = [
        bhairav_notes[0], bhairav_notes[1], bhairav_notes[0], bhairav_notes[6]/2, bhairav_notes[0],
        bhairav_notes[2], bhairav_notes[3], bhairav_notes[2], bhairav_notes[1], bhairav_notes[0],
        bhairav_notes[6]/2, bhairav_notes[0], bhairav_notes[1], bhairav_notes[2], bhairav_notes[3],
        bhairav_notes[4], bhairav_notes[5], bhairav_notes[4], bhairav_notes[3], bhairav_notes[2],
        bhairav_notes[0]
    ]
    
    comp_names = [
        "Sa", "Reb", "Sa", "Ni(lower)", "Sa",
        "Ga", "Ma", "Ga", "Reb", "Sa",
        "Ni(lower)", "Sa", "Reb", "Ga", "Ma",
        "Pa", "Dhab", "Pa", "Ma", "Ga",
        "Sa"
    ]
    
    durations = [0.3] * 4 + [0.6] + [0.3] * 4 + [0.6] + [0.3] * 4 + [0.6] + [0.3] * 5 + [0.9]
    
    # Play the composition
    for i in range(len(composition)):
        play_note(composition[i], comp_names[i], durations[i])
    
    print("\n=== Finished playing Raga Bhairav demonstration ===")

def print_usage():
    """Print usage information"""
    print("Usage: python indian_classical_audio.py [option]")
    print("Options:")
    print("  bilawal   - Demonstrate Raga Bilawal (similar to Western major scale)")
    print("  yaman     - Demonstrate Alap in Raga Yaman")
    print("  bhairav   - Demonstrate Raga Bhairav composition")
    print("  all       - Run all demonstrations")
    print("  (no args) - Run Raga Bilawal demonstration (default)")

def main():
    """Main function to run the demonstrations based on command-line arguments"""
    print("Indian Classical Music with Audio Output")
    print("======================================")
    
    # Get command-line argument if provided
    if len(sys.argv) > 1:
        option = sys.argv[1].lower()
    else:
        option = "bilawal"  # Default option
    
    try:
        if option == "bilawal":
            demonstrate_bilawal()
        elif option == "yaman":
            demonstrate_yaman()
        elif option == "bhairav":
            demonstrate_bhairav()
        elif option == "all":
            demonstrate_bilawal()
            demonstrate_yaman()
            demonstrate_bhairav()
        else:
            print(f"Unknown option: {option}")
            print_usage()
    except KeyboardInterrupt:
        print("\nProgram interrupted by user. Exiting...")
    finally:
        # Clean up
        player.close_stream()

if __name__ == "__main__":
    main()
