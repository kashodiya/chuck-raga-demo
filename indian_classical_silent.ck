
// Indian Classical Music - Aaroh and Avaroh (Silent Mode)
// This script demonstrates the ascending (aaroh) and descending (avaroh) 
// patterns of Raga Bilawal (similar to Western major scale)
// This version is designed to run without audio output for demonstration purposes

// Define the frequencies for Indian classical notes (Sa, Re, Ga, Ma, Pa, Dha, Ni, Sa)
// Based on middle C (C4) as Sa
[
    261.63, // Sa (C4)
    293.66, // Re (D4)
    329.63, // Ga (E4)
    349.23, // Ma (F4)
    392.00, // Pa (G4)
    440.00, // Dha (A4)
    493.88, // Ni (B4)
    523.25  // Sa (C5)
] @=> float notes[];

// Indian note names
["Sa", "Re", "Ga", "Ma", "Pa", "Dha", "Ni", "Sa"] @=> string noteNames[];

// Function to simulate playing a note (without audio)
fun void simulateNote(float freq, string name, dur duration) {
    <<< "Playing note:", name, "at frequency:", freq, "Hz" >>>;
    duration => now; // Wait for the duration
}

// Function to play a sequence of notes
fun void playSequence(float freqs[], string names[], dur noteLength) {
    for (0 => int i; i < freqs.size(); i++) {
        simulateNote(freqs[i], names[i], noteLength);
    }
}

// Print information
<<< "=== Indian Classical Aaroh (Ascending Scale) ===" >>>;

// Play Aaroh (ascending scale)
playSequence(notes, noteNames, 500::ms);

// Wait a bit
1::second => now;

// Print information
<<< "=== Indian Classical Avaroh (Descending Scale) ===" >>>;

// Create avaroh (descending scale) by reversing the notes array
float avaroh[notes.size()];
string avarohNames[noteNames.size()];
for (0 => int i; i < notes.size(); i++) {
    notes[notes.size() - 1 - i] => avaroh[i];
    noteNames[notes.size() - 1 - i] => avarohNames[i];
}

// Play Avaroh (descending scale)
playSequence(avaroh, avarohNames, 500::ms);

// Wait a bit before ending
1::second => now;

<<< "=== Finished playing Aaroh and Avaroh ===" >>>;
