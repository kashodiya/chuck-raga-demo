
#!/usr/bin/env python3

"""
Indian Classical Music Simulator

This script simulates the behavior of our ChucK scripts without requiring audio output.
It demonstrates the concepts of aaroh (ascending scale) and avaroh (descending scale)
in Indian classical music.
"""

import time
import math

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

def simulate_note(freq, name, duration):
    """Simulate playing a note (without audio)"""
    print(f"Playing note: {name} at frequency: {freq:.2f} Hz")
    time.sleep(duration)

def play_sequence(freqs, names, note_length):
    """Play a sequence of notes"""
    for i in range(len(freqs)):
        simulate_note(freqs[i], names[i], note_length)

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
        print(f"Playing note: {melody_names[i]} with expression")
        time.sleep(durations[i])
    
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
        print(f"Playing note: {comp_names[i]} at frequency: {composition[i]:.2f} Hz")
        time.sleep(durations[i])
    
    print("\n=== Finished playing Raga Bhairav demonstration ===")

def main():
    """Main function to run the demonstrations"""
    print("Indian Classical Music Simulator")
    print("===============================")
    
    while True:
        print("\nAvailable demonstrations:")
        print("1. Raga Bilawal (Similar to Western Major Scale)")
        print("2. Alap in Raga Yaman")
        print("3. Raga Bhairav Composition")
        print("4. Run all demonstrations")
        print("q. Quit")
        
        choice = input("\nEnter your choice (1-4 or q): ")
        
        if choice == '1':
            demonstrate_bilawal()
        elif choice == '2':
            demonstrate_yaman()
        elif choice == '3':
            demonstrate_bhairav()
        elif choice == '4':
            demonstrate_bilawal()
            demonstrate_yaman()
            demonstrate_bhairav()
        elif choice.lower() == 'q':
            print("Exiting...")
            break
        else:
            print("Invalid choice. Please try again.")

if __name__ == "__main__":
    main()
