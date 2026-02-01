#!/usr/bin/env python3
import subprocess
import sys

sounds = {'bd': "bruitages/bassdrum.wav",
          'mt': "bruitages/midtom.wav",
          'rim': "bruitages/rimshot.wav" }

sounds_short = {'bd': "bruitages/bassdrum_short.wav",
                'mt': "bruitages/midtom_short.wav",
                'rim': "bruitages/rimshot_short.wav" }


sequence = [['bd'],
            ['rim'],
            ['mt'],
            ['rim'],
            [],
            ['bd', 'rim', 'mt'],
            [],
            ['rim'],
            ['mt'],
            [],
            ['rim', 'bd'],
            ['mt'],
            ['rim'],
            [],
            ['rim'],
            ['mt']]

for i, s in enumerate(sequence):
    audio = f"bruitages/seq/seq{i+1:02d}.mp3"
    audio_short = f"bruitages/seq/seq{i+1:02d}_short.mp3"
    video = f"vids/seq{i+1:02d}.mp4"
    video_short = f"vids/seq{i+1:02d}_short.mp4"
    image = f"scenes/seq{i+1:02d}.jpg"

    if s == []:
        inputs = ["-i", "bruitages/claquement.wav"]
        inputs_short = ["-i", "bruitages/claquement_short.wav"]
    else:
        inputs = [ val for tup in [ ["-i", f"{sounds[i]}"] for i in s ] for val in tup ]
        inputs_short = [ val for tup in [ ["-i", f"{sounds_short[i]}"] for i in s ] for val in tup ]
    filter_opts = f"amix=inputs={str(len(inputs)/2)}:normalize=1"

    subprocess.run(["ffmpeg"] +
                   inputs +
                   ["-filter_complex", filter_opts,
                    "-c:a", "mp3",
                    "-b:a", "64k",
                    "-ac", "2", 
                    audio])
    
    subprocess.run(["ffmpeg"] +
                   inputs_short +
                   ["-filter_complex", filter_opts,
                    "-c:a", "mp3",
                    "-b:a", "64k",
                    "-ac", "2", 
                    audio_short])

    subprocess.run(["ffmpeg",
                    "-loop", "1",
                    "-i", image,
                    "-i", audio,
                    "-c:v", "libx264",
                    "-tune", "stillimage",
                    "-c:a", "copy",
                    "-shortest",
                    video])

    subprocess.run(["ffmpeg",
                    "-loop", "1",
                    "-i", image,
                    "-i", audio_short,
                    "-c:v", "libx264",
                    "-tune", "stillimage",
                    "-c:a", "copy",
                    "-shortest",
                    video_short])
