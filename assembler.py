#!/usr/bin/env python3
import subprocess
import os.path
import sys

if len(sys.argv) > 2:
    filename = sys.argv[1]
    output_root = sys.argv[2]
else:
    filename = 'storyboard.txt'
    output_root = 'story'

with open(filename, 'r') as f:
    fragment = 0

    image = ""
    for l in f.readlines():
        cols = l.rstrip().split(' ')

        if len(cols) < 1:
            continue

        if cols[0] == '#' or cols[0] == '':
            continue

        fragment += 1
        
        sound = cols[0]

        if len(cols) > 1:
            image = cols[1]

        if not os.path.exists(image):
            print(f"Image missing: {image}")
        #print(f"{sound} -> {image}")
            

        output = f"vids/{output_root}{fragment:03}.mp4"


        subprocess.run(["ffmpeg",
                        "-loop", "1",
                        "-i", image,
                        "-i", sound,
                        "-c:v", "libx264",
                        "-tune", "stillimage",
                        "-c:a", "mp3",
                        "-b:a", "64k",
                        "-ac", "2", 
                        "-shortest",
                        output])
