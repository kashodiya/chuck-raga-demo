// Indian Classical Music - Aaroh and Avaroh
// This script plays the ascending (aaroh) and descending (avaroh) 
// patterns of Raga Bilawal (similar to Western major scale)

// Sound generator
SinOsc s => ADSR e => NRev r => dac;
0.7 => s.gain;
0.1 => r.mix;

// ADSR envelope settings
e.set(10::ms, 100::ms, 0.7, 200::ms);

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

// Function to play a note with a specific duration
fun void playNote(float freq, dur duration) {
    freq => s.freq;
    1 => e.keyOn;
    duration * 0.8 => now; // Play note for 80% of duration
    1 => e.keyOff;
    duration * 0.2 => now; // Release for 20% of duration
}

// Function to play a sequence of notes
fun void playSequence(float freqs[], dur noteLength) {
    for (0 => int i; i < freqs.size(); i++) {
        <<< "Playing note:", i >>>;
        playNote(freqs[i], noteLength);
    }
}

// Print information
<<< "Playing Indian Classical Aaroh (Ascending Scale)" >>>;

// Play Aaroh (ascending scale)
playSequence(notes, 500::ms);

// Wait a bit
1::second => now;

// Print information
<<< "Playing Indian Classical Avaroh (Descending Scale)" >>>;

// Create avaroh (descending scale) by reversing the notes array
float avaroh[notes.size()];
for (0 => int i; i < notes.size(); i++) {
    notes[notes.size() - 1 - i] => avaroh[i];
}

// Play Avaroh (descending scale)
playSequence(avaroh, 500::ms);

// Wait a bit before ending
1::second => now;

<<< "Finished playing Aaroh and Avaroh" >>>;
