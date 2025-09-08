
// Indian Classical Music - Alap in Raga Yaman
// Raga Yaman is one of the fundamental ragas in Hindustani classical music
// This script plays a simple alap (melodic improvisation) in Raga Yaman

// Sound generator with a more traditional sound
SinOsc carrier => ADSR e => NRev r => dac;
SinOsc modulator => blackhole;

// Set up parameters for a more sitar-like sound
0.7 => carrier.gain;
0.15 => r.mix;

// ADSR envelope settings for a smoother sound
e.set(50::ms, 150::ms, 0.6, 300::ms);

// Modulation parameters for a more expressive sound
5.0 => float modIndex;
2.0 => float modRatio;

// Define the frequencies for Raga Yaman
// Yaman uses Sa Re Ga Ma# Pa Dha Ni Sa (where Ma# is sharp Ma)
// Based on middle C (C4) as Sa
[
    261.63, // Sa (C4)
    293.66, // Re (D4)
    329.63, // Ga (E4)
    370.00, // Ma# (F#4)
    392.00, // Pa (G4)
    440.00, // Dha (A4)
    493.88, // Ni (B4)
    523.25  // Sa (C5)
] @=> float notes[];

// Function to play a note with a specific duration and expression
fun void playNote(float freq, dur duration, float expression) {
    // Set the carrier frequency
    freq => carrier.freq;
    
    // Set the modulator frequency and index for expression
    freq * modRatio => modulator.freq;
    modIndex * expression => float currentIndex;
    
    // Apply frequency modulation for a more expressive sound
    1 => e.keyOn;
    
    // Add subtle vibrato for expression
    for (0 => int i; i < 10; i++) {
        freq * (1.0 + 0.005 * Math.sin(i * 0.5)) => carrier.freq;
        duration * 0.1 => now;
    }
    
    1 => e.keyOff;
    duration * 0.2 => now;
}

// Function to play a sequence with pauses and expression
fun void playSequence(float freqs[], dur noteLengths[], float expressions[]) {
    for (0 => int i; i < freqs.size(); i++) {
        <<< "Playing note:", i >>>;
        playNote(freqs[i], noteLengths[i], expressions[i]);
    }
}

// Print information
<<< "Playing Alap in Raga Yaman" >>>;

// Create a melodic pattern typical of an alap in Raga Yaman
// Initialize arrays with proper size
11 => int patternSize;
float melody[patternSize];
dur durations[patternSize];
float expressions[patternSize];

// Sa - - - Sa Re Ga - - - Ga Ma# - - - Pa - - - Dha Ni Sa - - - Sa - - -
notes[0] => melody[0];
notes[0] => melody[1];
notes[1] => melody[2];
notes[2] => melody[3];
notes[2] => melody[4];
notes[3] => melody[5];
notes[4] => melody[6];
notes[5] => melody[7];
notes[6] => melody[8];
notes[7] => melody[9];
notes[7] => melody[10];

// Durations for each note (alap has flexible timing)
800::ms => durations[0];
400::ms => durations[1];
300::ms => durations[2];
800::ms => durations[3];
400::ms => durations[4];
800::ms => durations[5];
800::ms => durations[6];
300::ms => durations[7];
300::ms => durations[8];
800::ms => durations[9];
1000::ms => durations[10];

// Expression values for each note (higher = more vibrato and modulation)
0.5 => expressions[0];
0.6 => expressions[1];
0.7 => expressions[2];
0.8 => expressions[3];
0.9 => expressions[4];
1.0 => expressions[5];
0.9 => expressions[6];
0.8 => expressions[7];
0.9 => expressions[8];
1.0 => expressions[9];
0.5 => expressions[10];

// Play the alap
playSequence(melody, durations, expressions);

// Wait a bit before ending
1::second => now;

<<< "Finished playing Alap in Raga Yaman" >>>;
