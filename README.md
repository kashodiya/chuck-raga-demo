# Indian Classical Music with ChucK

This project demonstrates basic concepts of Indian classical music using the ChucK programming language for audio synthesis and music creation, with a Python simulator for environments without audio capabilities.

## What is ChucK?

ChucK is a programming language for real-time sound synthesis and music creation. It offers a unique time-based, concurrent programming model that is precise and expressive (called "strongly-timed"), dynamic control rates, and the ability to add and modify code on-the-fly.

## Indian Classical Music Concepts

### Basic Terminology

- **Raga**: A melodic framework with a specific set of notes and characteristic phrases that forms the basis of improvisation and composition
- **Aaroh**: The ascending sequence of notes in a raga
- **Avaroh**: The descending sequence of notes in a raga
- **Alap**: A rhythmless improvisation that introduces the raga
- **Swar (Notes)**: Sa, Re, Ga, Ma, Pa, Dha, Ni (similar to Western Do, Re, Mi, Fa, Sol, La, Ti)
- **Komal (Flat)**: Flattened notes, e.g., komal Re (Reb), komal Ga (Gab)
- **Tivra (Sharp)**: Sharpened notes, e.g., tivra Ma (Ma#)

## Scripts in this Project

### ChucK Scripts

1. **indian_classical.ck**: A simple demonstration of aaroh (ascending) and avaroh (descending) scales in Raga Bilawal (similar to Western major scale)

2. **indian_classical_alap.ck**: A more advanced script that plays a simple alap (melodic improvisation) in Raga Yaman, which uses Sa Re Ga Ma# Pa Dha Ni Sa

3. **bhairav_composition.ck**: A comprehensive script that demonstrates aaroh, avaroh, and a simple composition in Raga Bhairav, a morning raga with flat second and sixth notes (komal Re and komal Dha)

4. **indian_classical_silent.ck**: A version of the basic script designed to run without audio output, for demonstration purposes

### Python Simulator

For environments without audio capabilities, we've included a Python simulator:

- **indian_classical_simulator.py**: Simulates the behavior of our ChucK scripts without requiring audio output. It demonstrates the concepts of aaroh, avaroh, and compositions in different ragas.

## How to Run

### Running ChucK Scripts

To run the ChucK scripts, you need to have ChucK installed on your system. Then you can run any script using the command:

```bash
chuck script_name.ck
```

For example:

```bash
chuck indian_classical.ck
```

You can also use the provided shell script:

```bash
./run_examples.sh
```

### Running the Python Simulator

For environments without audio capabilities, you can run the Python simulator:

```bash
python indian_classical_simulator.py
```

or

```bash
./indian_classical_simulator.py
```

### Playing with Actual Audio (Mac/Linux)

For Mac or Linux systems where you want to hear the actual audio:

1. Install the required Python packages:

```bash
pip install synthesizer numpy
```

2. Run the audio-enabled Python script:

```bash
python indian_classical_audio.py
```

or

```bash
./indian_classical_audio.py
```

You can specify which raga to play:

```bash
python indian_classical_audio.py bilawal  # Play Raga Bilawal
python indian_classical_audio.py yaman    # Play Raga Yaman
python indian_classical_audio.py bhairav  # Play Raga Bhairav
python indian_classical_audio.py all      # Play all ragas
```

## Featured Ragas

### Basic Examples
1. **Raga Bilawal**: Similar to the Western major scale, using Sa Re Ga Ma Pa Dha Ni Sa
2. **Raga Yaman**: A popular evening raga that uses Sa Re Ga Ma# Pa Dha Ni Sa (with sharp Ma)
3. **Raga Bhairav**: A morning raga with flat second and sixth notes (komal Re and komal Dha)

### Advanced Examples
Our advanced examples include more ragas with pakads (characteristic phrases) and alap (melodic improvisation):

4. **Raga Malkauns**: A night raga using Sa Gab Ma Dhab Nib Sa (pentatonic scale)
5. **Raga Darbari**: A late night raga using Sa Reb Ga Ma Pa Dhab Nib Sa
6. **Raga Bageshri**: A night raga using Sa Reb Ga Ma Pa Dhab Ni Sa

## Indian Classical Music Concepts

### Additional Terminology
- **Pakad**: A characteristic phrase that helps identify a raga
- **Alap**: A rhythmless improvisation that introduces the raga
- **Komal Swar**: Flat notes (e.g., Reb, Gab, Dhab, Nib)
- **Tivra Swar**: Sharp notes (e.g., Ma#)
- **Aaroh**: Ascending sequence of notes in a raga
- **Avaroh**: Descending sequence of notes in a raga
- **Samay (Time)**: Many ragas are associated with specific times of day

## Learning More

To learn more about Indian classical music:
- [Raga - Wikipedia](https://en.wikipedia.org/wiki/Raga)
- [Introduction to Hindustani Classical Music](https://www.raag-hindustani.com/)

To learn more about ChucK:
- [ChucK Official Website](https://chuck.stanford.edu/)
- [ChucK Documentation](https://chuck.stanford.edu/doc/)
