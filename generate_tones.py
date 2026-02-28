import numpy as np
import wave
import struct
import os

def generate_tone(filename, duration, frequencies, wave_type='sine'):
    sample_rate = 44100
    t = np.linspace(0, duration, int(sample_rate * duration), endpoint=False)
    
    signal = np.zeros_like(t)
    for f in frequencies:
        if wave_type == 'sine':
            signal += np.sin(2 * np.pi * f * t)
        elif wave_type == 'square':
            signal += np.sign(np.sin(2 * np.pi * f * t))
            
    # Normalize and convert to 16-bit PCM
    signal = signal / np.max(np.abs(signal))
    signal = np.int16(signal * 32767)
    
    with wave.open(filename, 'w') as wav_file:
        wav_file.setnchannels(1)
        wav_file.setsampwidth(2)
        wav_file.setframerate(sample_rate)
        
        for sample in signal:
            data = struct.pack('<h', sample)
            wav_file.writeframesraw(data)

android_path = 'android/app/src/main/res/raw/'
ios_path = 'ios/Runner/'

os.makedirs(android_path, exist_ok=True)
os.makedirs(ios_path, exist_ok=True)

# Tone 1: Standard clear beep
generate_tone(android_path + 'tone1.wav', 2.0, [880, 1760], 'sine')
generate_tone(ios_path + 'tone1.wav', 2.0, [880, 1760], 'sine')

# Tone 2: Urgent square wave
generate_tone(android_path + 'tone2.wav', 2.0, [440, 880], 'square')
generate_tone(ios_path + 'tone2.wav', 2.0, [440, 880], 'square')

# Tone 3: Lower pitched chime
generate_tone(android_path + 'tone3.wav', 2.0, [523.25, 659.25, 783.99], 'sine')
generate_tone(ios_path + 'tone3.wav', 2.0, [523.25, 659.25, 783.99], 'sine')

print("Generated 3 alarm tones in Android and iOS folders.")
