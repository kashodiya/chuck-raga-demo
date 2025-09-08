
// Advanced Indian Classical Music Examples
// Featuring multiple ragas with pakads (characteristic phrases) and alap

// Sound generator with a more traditional sound
SinOsc carrier => ADSR e => NRev r => dac;
SinOsc modulator => blackhole;

// Set up parameters for a more traditional sound
0.7 => carrier.gain;
0.2 => r.mix;

// ADSR envelope settings
e.set(30::ms, 100::ms, 0.7, 250::ms);

// Modulation parameters
3.0 => float modIndex;
1.5 => float modRatio;

// Base frequency for Sa (C4)
261.63 => float Sa;

// Define common note ratios (relative to Sa)
[
    1.0,    // Sa
    16.0/15.0,  // Komal Re (flat)
    9.0/8.0,    // Shuddha Re (natural)
    6.0/5.0,    // Komal Ga (flat)
    5.0/4.0,    // Shuddha Ga (natural)
    4.0/3.0,    // Shuddha Ma (natural)
    45.0/32.0,  // Tivra Ma (sharp)
    3.0/2.0,    // Pa
    8.0/5.0,    // Komal Dha (flat)
    5.0/3.0,    // Shuddha Dha (natural)
    16.0/9.0,   // Komal Ni (flat)
    15.0/8.0,   // Shuddha Ni (natural)
    2.0         // Sa (upper octave)
] @=> float ratios[];

// Note names for reference
[
    "Sa", "Reb", "Re", "Gab", "Ga", "Ma", "Ma#", "Pa", "Dhab", "Dha", "Nib", "Ni", "Sa'"
] @=> string noteNames[];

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

// Function to create a raga scale based on the specified note indices
fun float[] createRagaScale(int indices[]) {
    float scale[indices.size()];
    for (0 => int i; i < indices.size(); i++) {
        Sa * ratios[indices[i]] => scale[i];
    }
    return scale;
}

// Function to create note names for a raga based on the specified note indices
fun string[] createRagaNames(int indices[]) {
    string names[indices.size()];
    for (0 => int i; i < indices.size(); i++) {
        noteNames[indices[i]] => names[i];
    }
    return names;
}

// Function to play a pakad (characteristic phrase) of a raga
fun void playPakad(float scale[], string names[], int pattern[], dur noteLength) {
    float pakad[pattern.size()];
    string pakadNames[pattern.size()];
    dur pakadDurations[pattern.size()];
    float pakadExpressions[pattern.size()];
    
    for (0 => int i; i < pattern.size(); i++) {
        scale[pattern[i]] => pakad[i];
        names[pattern[i]] => pakadNames[i];
        noteLength => pakadDurations[i];
        0.8 => pakadExpressions[i];
    }
    
    <<< "Playing pakad (characteristic phrase):" >>>;
    for (0 => int i; i < pakadNames.size(); i++) {
        <<< pakadNames[i] >>>;
    }
    
    for (0 => int i; i < pakad.size(); i++) {
        <<< "Playing:", pakadNames[i], "at frequency:", pakad[i] >>>;
        playNote(pakad[i], pakadDurations[i], pakadExpressions[i]);
    }
}

// Function to play a simple alap in a raga
fun void playAlap(float scale[], string names[]) {
    <<< "Playing alap (melodic improvisation):" >>>;
    
    // Start with Sa, explore lower octave
    playNote(scale[0]/2, 800::ms, 0.7);
    playNote(scale[0], 600::ms, 0.8);
    
    // Gradually introduce other notes
    for (1 => int i; i < scale.size()-1; i++) {
        playNote(scale[i], 500::ms, 0.8);
        playNote(scale[0], 300::ms, 0.7);
    }
    
    // Reach upper Sa
    playNote(scale[scale.size()-1], 800::ms, 0.9);
    
    // Descend back
    for (scale.size()-2 => int i; i >= 0; i--) {
        playNote(scale[i], 400::ms, 0.8);
    }
    
    // End on Sa
    playNote(scale[0], 1000::ms, 0.7);
}

// ======= RAGA DEFINITIONS =======

// 1. Raga Bhairav (morning raga)
// Sa Reb Ga Ma Pa Dhab Ni Sa
[0, 1, 4, 5, 7, 8, 11, 12] @=> int bhairavIndices[];
float bhairavScale[bhairavIndices.size()];
string bhairavNames[bhairavIndices.size()];
createRagaScale(bhairavIndices) @=> bhairavScale;
createRagaNames(bhairavIndices) @=> bhairavNames;

// 2. Raga Yaman (evening raga)
// Sa Re Ga Ma# Pa Dha Ni Sa
[0, 2, 4, 6, 7, 9, 11, 12] @=> int yamanIndices[];
float yamanScale[yamanIndices.size()];
string yamanNames[yamanIndices.size()];
createRagaScale(yamanIndices) @=> yamanScale;
createRagaNames(yamanIndices) @=> yamanNames;

// 3. Raga Malkauns (night raga)
// Sa Gab Ma Dhab Nib Sa
[0, 3, 5, 8, 10, 12] @=> int malkaunsIndices[];
float malkaunsScale[malkaunsIndices.size()];
string malkaunsNames[malkaunsIndices.size()];
createRagaScale(malkaunsIndices) @=> malkaunsScale;
createRagaNames(malkaunsIndices) @=> malkaunsNames;

// 4. Raga Darbari (late night raga)
// Sa Reb Ga Ma Pa Dhab Nib Sa
[0, 1, 4, 5, 7, 8, 10, 12] @=> int darbariIndices[];
float darbariScale[darbariIndices.size()];
string darbariNames[darbariIndices.size()];
createRagaScale(darbariIndices) @=> darbariScale;
createRagaNames(darbariIndices) @=> darbariNames;

// 5. Raga Bageshri (night raga)
// Sa Reb Ga Ma Pa Dhab Ni Sa
[0, 1, 4, 5, 7, 8, 11, 12] @=> int bageshriIndices[];
float bageshriScale[bageshriIndices.size()];
string bageshriNames[bageshriIndices.size()];
createRagaScale(bageshriIndices) @=> bageshriScale;
createRagaNames(bageshriIndices) @=> bageshriNames;

// ======= DEMONSTRATION =======

// Demonstrate Raga Bhairav
<<< "=== Raga Bhairav (Morning Raga) ===" >>>;
<<< "Aaroh (Ascending): Sa Reb Ga Ma Pa Dhab Ni Sa" >>>;
<<< "Avaroh (Descending): Sa Ni Dhab Pa Ma Ga Reb Sa" >>>;

// Play aaroh and avaroh
for (0 => int i; i < bhairavScale.size(); i++) {
    playNote(bhairavScale[i], 400::ms, 0.8);
}
1::second => now;
for (bhairavScale.size()-1 => int i; i >= 0; i--) {
    playNote(bhairavScale[i], 400::ms, 0.8);
}
1::second => now;

// Play Bhairav pakad (characteristic phrase)
// Sa Reb Sa, Dhab Ni Dhab, Pa Ga, Ma Reb Sa
[0, 1, 0, 5, 6, 5, 4, 2, 3, 1, 0] @=> int bhairavPakad[];
playPakad(bhairavScale, bhairavNames, bhairavPakad, 400::ms);
1::second => now;

// Play a simple alap in Bhairav
playAlap(bhairavScale, bhairavNames);
1::second => now;

// Demonstrate Raga Yaman
<<< "=== Raga Yaman (Evening Raga) ===" >>>;
<<< "Aaroh (Ascending): Sa Re Ga Ma# Pa Dha Ni Sa" >>>;
<<< "Avaroh (Descending): Sa Ni Dha Pa Ma# Ga Re Sa" >>>;

// Play aaroh and avaroh
for (0 => int i; i < yamanScale.size(); i++) {
    playNote(yamanScale[i], 400::ms, 0.8);
}
1::second => now;
for (yamanScale.size()-1 => int i; i >= 0; i--) {
    playNote(yamanScale[i], 400::ms, 0.8);
}
1::second => now;

// Play Yaman pakad (characteristic phrase)
// Ni Re Ga, Ma# Ga, Re Sa
[6, 1, 2, 3, 2, 1, 0] @=> int yamanPakad[];
playPakad(yamanScale, yamanNames, yamanPakad, 400::ms);
1::second => now;

// Play a simple alap in Yaman
playAlap(yamanScale, yamanNames);
1::second => now;

// Demonstrate Raga Malkauns
<<< "=== Raga Malkauns (Night Raga) ===" >>>;
<<< "Aaroh (Ascending): Sa Gab Ma Dhab Nib Sa" >>>;
<<< "Avaroh (Descending): Sa Nib Dhab Ma Gab Sa" >>>;

// Play aaroh and avaroh
for (0 => int i; i < malkaunsScale.size(); i++) {
    playNote(malkaunsScale[i], 400::ms, 0.8);
}
1::second => now;
for (malkaunsScale.size()-1 => int i; i >= 0; i--) {
    playNote(malkaunsScale[i], 400::ms, 0.8);
}
1::second => now;

// Play Malkauns pakad (characteristic phrase)
// Sa Nib Dhab Ma, Ma Gab Sa
[0, 4, 3, 2, 2, 1, 0] @=> int malkaunsPakad[];
playPakad(malkaunsScale, malkaunsNames, malkaunsPakad, 400::ms);
1::second => now;

// Play a simple alap in Malkauns
playAlap(malkaunsScale, malkaunsNames);
1::second => now;

// Demonstrate Raga Darbari
<<< "=== Raga Darbari (Late Night Raga) ===" >>>;
<<< "Aaroh (Ascending): Sa Reb Ga Ma Pa Dhab Nib Sa" >>>;
<<< "Avaroh (Descending): Sa Nib Dhab Pa Ma Ga Reb Sa" >>>;

// Play aaroh and avaroh
for (0 => int i; i < darbariScale.size(); i++) {
    playNote(darbariScale[i], 400::ms, 0.8);
}
1::second => now;
for (darbariScale.size()-1 => int i; i >= 0; i--) {
    playNote(darbariScale[i], 400::ms, 0.8);
}
1::second => now;

// Play Darbari pakad (characteristic phrase)
// Re Ga Sa, Nib Dhab Pa, Ma Ga Re Sa
[1, 2, 0, 6, 5, 4, 3, 2, 1, 0] @=> int darbariPakad[];
playPakad(darbariScale, darbariNames, darbariPakad, 400::ms);
1::second => now;

// Play a simple alap in Darbari
playAlap(darbariScale, darbariNames);
1::second => now;

// Demonstrate Raga Bageshri
<<< "=== Raga Bageshri (Night Raga) ===" >>>;
<<< "Aaroh (Ascending): Sa Reb Ga Ma Pa Dhab Ni Sa" >>>;
<<< "Avaroh (Descending): Sa Ni Dhab Pa Ma Ga Reb Sa" >>>;

// Play aaroh and avaroh
for (0 => int i; i < bageshriScale.size(); i++) {
    playNote(bageshriScale[i], 400::ms, 0.8);
}
1::second => now;
for (bageshriScale.size()-1 => int i; i >= 0; i--) {
    playNote(bageshriScale[i], 400::ms, 0.8);
}
1::second => now;

// Play Bageshri pakad (characteristic phrase)
// Ma Ga, Reb Ni Sa
[3, 2, 1, 6, 0] @=> int bageshriPakad[];
playPakad(bageshriScale, bageshriNames, bageshriPakad, 400::ms);
1::second => now;

// Play a simple alap in Bageshri
playAlap(bageshriScale, bageshriNames);
1::second => now;

<<< "Demonstration of ragas complete!" >>>;
