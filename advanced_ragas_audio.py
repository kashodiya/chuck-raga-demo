

#!/usr/bin/env python3

"""
Advanced Indian Classical Music with Audio Output

This script demonstrates multiple ragas with pakads (characteristic phrases) and alap (melodic improvisation)
using actual audio output. It works on Mac/Linux systems with Python installed.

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

# Base frequency for Sa (C4)
Sa = 261.63

# Define common note ratios (relative to Sa)
ratios = [
    1.0,        # Sa
    16.0/15.0,  # Komal Re (flat)
    9.0/8.0,    # Shuddha Re (natural)
    6.0/5.0,    # Komal Ga (flat)
    5.0/4.0,    # Shuddha Ga (natural)
    4.0/3.0,    # Shuddha Ma (natural)
    45.0/32.0,  # Tivra Ma (sharp)
    3.0/2.0,    # Pa
    8.0/5.0,    # Komal Dha (flat)
    5.0/3.0,    # Shuddha Dha (natural)
    16.0/9.0,   # Komal Ni (flat)
    15.0/8.0,   # Shuddha Ni (natural)
    2.0         # Sa (upper octave)
]

# Note names for reference
note_names = [
    "Sa", "Reb", "Re", "Gab", "Ga", "Ma", "Ma#", "Pa", "Dhab", "Dha", "Nib", "Ni", "Sa'"
]

def play_note(freq, name, duration, expression=0.8):
    """Play a note with actual audio output"""
    print(f"Playing note: {name} at frequency: {freq:.2f} Hz")
    
    # Generate audio and play it
    wave = synthesizer.generate_constant_wave(freq, duration)
    player.play_wave(wave)
    
    # Small gap between notes
    time.sleep(0.1)

def play_sequence(freqs, names, durations):
    """Play a sequence of notes with audio"""
    for i in range(len(freqs)):
        play_note(freqs[i], names[i], durations[i])

def create_raga_scale(indices):
    """Create a raga scale based on the specified note indices"""
    scale = [Sa * ratios[i] for i in indices]
    names = [note_names[i] for i in indices]
    return scale, names

def play_pakad(scale, names, pattern, note_length):
    """Play a pakad (characteristic phrase) of a raga"""
    pakad = [scale[i] for i in pattern]
    pakad_names = [names[i] for i in pattern]
    
    print("\nPlaying pakad (characteristic phrase):")
    print(" ".join(pakad_names))
    
    for i in range(len(pakad)):
        play_note(pakad[i], pakad_names[i], note_length)

def play_alap(scale, names):
    """Play a simple alap in a raga"""
    print("\nPlaying alap (melodic improvisation):")
    
    # Start with Sa, explore lower octave
    play_note(scale[0]/2, f"{names[0]}(lower)", 0.8)
    play_note(scale[0], names[0], 0.6)
    
    # Gradually introduce other notes
    for i in range(1, len(scale)-1):
        play_note(scale[i], names[i], 0.5)
        play_note(scale[0], names[0], 0.3)
    
    # Reach upper Sa
    play_note(scale[-1], names[-1], 0.8)
    
    # Descend back
    for i in range(len(scale)-2, -1, -1):
        play_note(scale[i], names[i], 0.4)
    
    # End on Sa
    play_note(scale[0], names[0], 1.0)

def demonstrate_raga(name, description, indices, pakad_pattern):
    """Demonstrate a raga with aaroh, avaroh, pakad, and alap"""
    print(f"\n=== Raga {name} ({description}) ===")
    
    scale, names = create_raga_scale(indices)
    
    # Display aaroh and avaroh
    print(f"Aaroh (Ascending): {' '.join(names)}")
    print(f"Avaroh (Descending): {' '.join(names[::-1])}")
    
    # Play aaroh (ascending scale)
    print("\nPlaying aaroh (ascending scale):")
    for i in range(len(scale)):
        play_note(scale[i], names[i], 0.4)
    
    time.sleep(1)
    
    # Play avaroh (descending scale)
    print("\nPlaying avaroh (descending scale):")
    for i in range(len(scale)-1, -1, -1):
        play_note(scale[i], names[i], 0.4)
    
    time.sleep(1)
    
    # Play pakad (characteristic phrase)
    play_pakad(scale, names, pakad_pattern, 0.4)
    
    time.sleep(1)
    
    # Play alap (melodic improvisation)
    play_alap(scale, names)
    
    time.sleep(1)

def main():
    """Main function to demonstrate ragas"""
    print("Advanced Indian Classical Music Demonstration")
    print("===========================================")
    
    try:
        # 1. Raga Bhairav (morning raga)
        bhairav_indices = [0, 1, 4, 5, 7, 8, 11, 12]  # Sa Reb Ga Ma Pa Dhab Ni Sa
        bhairav_pakad = [0, 1, 0, 5, 6, 5, 4, 2, 3, 1, 0]  # Sa Reb Sa, Dhab Ni Dhab, Pa Ga, Ma Reb Sa
        demonstrate_raga("Bhairav", "Morning Raga", bhairav_indices, bhairav_pakad)
        
        # 2. Raga Yaman (evening raga)
        yaman_indices = [0, 2, 4, 6, 7, 9, 11, 12]  # Sa Re Ga Ma# Pa Dha Ni Sa
        yaman_pakad = [6, 1, 2, 3, 2, 1, 0]  # Ni Re Ga, Ma# Ga, Re Sa
        demonstrate_raga("Yaman", "Evening Raga", yaman_indices, yaman_pakad)
        
        # 3. Raga Malkauns (night raga)
        malkauns_indices = [0, 3, 5, 8, 10, 12]  # Sa Gab Ma Dhab Nib Sa
        malkauns_pakad = [0, 4, 3, 2, 2, 1, 0]  # Sa Nib Dhab Ma, Ma Gab Sa
        demonstrate_raga("Malkauns", "Night Raga", malkauns_indices, malkauns_pakad)
        
        # 4. Raga Darbari (late night raga)
        darbari_indices = [0, 1, 4, 5, 7, 8, 10, 12]  # Sa Reb Ga Ma Pa Dhab Nib Sa
        darbari_pakad = [1, 2, 0, 6, 5, 4, 3, 2, 1, 0]  # Re Ga Sa, Nib Dhab Pa, Ma Ga Re Sa
        demonstrate_raga("Darbari", "Late Night Raga", darbari_indices, darbari_pakad)
        
        # 5. Raga Bageshri (night raga)
        bageshri_indices = [0, 1, 4, 5, 7, 8, 11, 12]  # Sa Reb Ga Ma Pa Dhab Ni Sa
        bageshri_pakad = [3, 2, 1, 6, 0]  # Ma Ga, Reb Ni Sa
        demonstrate_raga("Bageshri", "Night Raga", bageshri_indices, bageshri_pakad)
        
        print("\nDemonstration of ragas complete!")
        
    except KeyboardInterrupt:
        print("\nProgram interrupted by user. Exiting...")
    finally:
        # Clean up
        player.close_stream()

if __name__ == "__main__":
    main()

