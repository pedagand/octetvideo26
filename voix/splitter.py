#!/usr/bin/env python3
import subprocess

audio_file = "280126_182821_Tr1_2.WAV"

with open('splits.txt', 'r') as f:
    fragment = 0
    for l in f.readlines():
        cols = l.rstrip().split(' ')
        if len(cols) < 2:
            break

        if cols[0] == '#':
            continue

        fragment += 1
        
        c0 = "c0"
        c1 = "c1"
        if cols[0] == 'L':
            c1 = "c0"
        elif cols[0] == 'R':
            c0 = "c1"
        else:
            assert (cols[0] == 'B')

        start = float(cols[1])
        duration = float(cols[2]) - start

        output = f"splits/{fragment:02}_{cols[1]}_{cols[2]}.wav"

        subprocess.run(["ffmpeg",
                        "-ss", str(start),
                        "-t", str(duration),
                        "-i", audio_file,
                        "-af", f"volume=20dB,pan=stereo|c0={c0}|c1={c1}",
                        output])

