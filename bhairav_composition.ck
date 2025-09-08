
// Indian Classical Music - Raga Bhairav Composition
// Raga Bhairav is a morning raga with flat second (komal Re) and flat sixth (komal Dha)
// This script demonstrates aaroh, avaroh, and a simple composition in Raga Bhairav

// Sound generator with a more traditional sound
SinOsc carrier => ADSR e => NRev r => dac;
SinOsc modulator => blackhole;

// Set up parameters for a more tanpura-like drone sound
0.6 => carrier.gain;
0.2 => r.mix;

// ADSR envelope settings
e.set(30::ms, 100::ms, 0.7, 250::ms);

// Modulation parameters
3.0 => float modIndex;
1.5 => float modRatio;

// Define the frequencies for Raga Bhairav
// Bhairav uses Sa Reb Ga Ma Pa Dhab Ni Sa (where Reb and Dhab are flat)
// Based on middle C (C4) as Sa
[
    261.63, // Sa (C4)
    277.18, // Reb (Db4) - flat Re
    329.63, // Ga (E4)
    349.23, // Ma (F4)
    392.00, // Pa (G4)
    415.30, // Dhab (Ab4) - flat Dha
    493.88, // Ni (B4)
    523.25  // Sa (C5)
] @=> float bhairav[];

// Tanpura drone notes (Sa and Pa)
[bhairav[0], bhairav[4], bhairav[0]/2, bhairav[4]/2] @=> float drone[];

// Function to play a note with a specific duration and expression
fun void playNote(float freq, dur duration, float expression) {
    // Set the carrier frequency
    freq => carrier.freq;
    
    // Set the modulator frequency and index for expression
    freq * modRatio => modulator.freq;
    modIndex * expression => float currentIndex;
    
    // Apply frequency modulation for a more expressive sound
    1 => e.keyOn;
    
    // Add subtle pitch bend for expression (gamak)
    for (0 => int i; i < 10; i++) {
        freq * (1.0 + 0.003 * Math.sin(i * 0.7)) => carrier.freq;
        duration * 0.1 => now;
    }
    
    1 => e.keyOff;
    duration * 0.2 => now;
}

// Function to play a sequence with pauses and expression
fun void playSequence(float freqs[], dur noteLengths[], float expressions[]) {
    for (0 => int i; i < freqs.size(); i++) {
        <<< "Playing note:", i, "Frequency:", freqs[i] >>>;
        playNote(freqs[i], noteLengths[i], expressions[i]);
    }
}

// Function to play tanpura drone in the background
fun void playDrone() {
    while (true) {
        for (0 => int i; i < drone.size(); i++) {
            drone[i] => carrier.freq;
            1 => e.keyOn;
            500::ms => now;
            1 => e.keyOff;
            100::ms => now;
        }
    }
}

// Print information
<<< "Playing Raga Bhairav - Aaroh (Ascending Scale)" >>>;

// Play Aaroh (ascending scale)
float aaroh[bhairav.size()];
dur aarohDurations[bhairav.size()];
float aarohExpressions[bhairav.size()];

for (0 => int i; i < bhairav.size(); i++) {
    bhairav[i] => aaroh[i];
    400::ms => aarohDurations[i];
    0.7 => aarohExpressions[i];
}

playSequence(aaroh, aarohDurations, aarohExpressions);

// Wait a bit
1::second => now;

// Print information
<<< "Playing Raga Bhairav - Avaroh (Descending Scale)" >>>;

// Create avaroh (descending scale)
float avaroh[bhairav.size()];
dur avarohDurations[bhairav.size()];
float avarohExpressions[bhairav.size()];

for (0 => int i; i < bhairav.size(); i++) {
    bhairav[bhairav.size() - 1 - i] => avaroh[i];
    400::ms => avarohDurations[i];
    0.7 => avarohExpressions[i];
}

playSequence(avaroh, avarohDurations, avarohExpressions);

// Wait a bit
1::second => now;

// Print information
<<< "Playing a simple composition in Raga Bhairav" >>>;

// Create a simple composition in Raga Bhairav
21 => int compSize; // Total number of notes in the composition
float composition[compSize];
dur compDurations[compSize];
float compExpressions[compSize];

// Sa Reb Sa Ni Sa - Ga Ma Ga Re Sa - Ni Sa Reb Ga Ma - Pa Dhab Pa Ma Ga - Sa
// First phrase
bhairav[0] => composition[0];
bhairav[1] => composition[1];
bhairav[0] => composition[2];
bhairav[6]/2 => composition[3];
bhairav[0] => composition[4];

// Second phrase
bhairav[2] => composition[5];
bhairav[3] => composition[6];
bhairav[2] => composition[7];
bhairav[1] => composition[8];
bhairav[0] => composition[9];

// Third phrase
bhairav[6]/2 => composition[10];
bhairav[0] => composition[11];
bhairav[1] => composition[12];
bhairav[2] => composition[13];
bhairav[3] => composition[14];

// Fourth phrase
bhairav[4] => composition[15];
bhairav[5] => composition[16];
bhairav[4] => composition[17];
bhairav[3] => composition[18];
bhairav[2] => composition[19];
bhairav[0] => composition[20];

// Durations for each note
// First phrase
300::ms => compDurations[0];
300::ms => compDurations[1];
300::ms => compDurations[2];
300::ms => compDurations[3];
600::ms => compDurations[4];

// Second phrase
300::ms => compDurations[5];
300::ms => compDurations[6];
300::ms => compDurations[7];
300::ms => compDurations[8];
600::ms => compDurations[9];

// Third phrase
300::ms => compDurations[10];
300::ms => compDurations[11];
300::ms => compDurations[12];
300::ms => compDurations[13];
600::ms => compDurations[14];

// Fourth phrase
300::ms => compDurations[15];
300::ms => compDurations[16];
300::ms => compDurations[17];
300::ms => compDurations[18];
300::ms => compDurations[19];
900::ms => compDurations[20];

// Expression values for each note
for (0 => int i; i < compSize; i++) {
    0.7 + 0.3 * Math.random2f(0.0, 1.0) => compExpressions[i];
}

// Play the composition
playSequence(composition, compDurations, compExpressions);

// Wait a bit before ending
1::second => now;

<<< "Finished playing Raga Bhairav demonstration" >>>;
