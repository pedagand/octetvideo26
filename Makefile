all: euclid.mp4

euclid.mp4: vids/story001.mp4 vids/clyde.mp4 vids/turing.mp4 vids/seq.mp4 vids/seqx2.mp4 vids/seq_short.mp4 vids/seq_shortx2.mp4 vids/fin001.mp4
	ls vids/story*.mp4 > files.txt
	echo "vids/clyde.mp4" >> files.txt
	echo "vids/turing.mp4" >> files.txt
	echo "vids/seq.mp4" >> files.txt
	echo "vids/seqx2.mp4" >> files.txt
	echo "vids/seq_short.mp4" >> files.txt
	echo "vids/seq_short.mp4" >> files.txt
	echo "vids/seq_shortx2.mp4" >> files.txt
	echo "vids/seq_shortx2.mp4" >> files.txt
	echo "vids/seq_shortx2.mp4" >> files.txt
	echo "vids/seq_shortx2.mp4" >> files.txt
	ls vids/fin*.mp4 >> files.txt
	sed -i "s/^/file '/; s/$$/'/" files.txt
	ffmpeg \
	  -f concat \
	  -safe 0 \
	  -i files.txt \
	  -c:v libx264 \
	  -c:a mp3 \
	  $@
	rm files.txt

################################################################

vids/story001.mp4: assembler.py storyboard.txt voix/splits/01_4.26_6.08.wav
	mkdir -p vids && python3 assembler.py

voix/splits/01_4.26_6.08.wav: voix/splitter.py voix/280126_182821_Tr1_2.WAV
	cd voix/ && mkdir -p splits && python3 splitter.py


################################################################

vids/clyde.mp4: vids/clyde_stopmotion.mp4 voix/splits/39_134.10_136.16.wav
	ffmpeg \
	  -i vids/clyde_stopmotion.mp4 \
	  -i voix/splits/39_134.10_136.16.wav \
      -c:v libx264 \
	  -c:a mp3 \
	  -b:a 64k \
      -ac 2 \
	  -map 0:v:0 \
	  -map 1:a:0 \
	  -shortest \
	  $@

vids/clyde_stopmotion.mp4:
	ffmpeg \
	  -f image2 \
	  -framerate 12 \
	  -pattern_type sequence \
	  -start_number 5948 \
	  -i "scenes/DSC%05d.JPG" \
      -filter:v fps=25 \
	  $@

################################################################

vids/turing.mp4: vids/turing_stopmotion.mp4 voix/splits/40_136.85_145.86.wav
	ffmpeg \
	  -i vids/turing_stopmotion.mp4 \
	  -i voix/splits/40_136.85_145.86.wav \
      -c:v libx264 \
	  -c:a mp3 \
	  -b:a 64k \
      -ac 2 \
	  -map 0:v:0 \
	  -map 1:a:0 \
	  -shortest \
	  $@

vids/turing_stopmotion.mp4:
	ffmpeg \
	  -f image2 \
	  -framerate 3.2 \
	  -pattern_type sequence \
	  -start_number 5888 \
	  -i "scenes/DSC%05d.JPG" \
      -filter:v fps=25 \
	  $@

################################################################

vids/seq01.mp4: bruitages/bassdrum.wav bruitages/claquement.wav bruitages/midtom.wav bruitages/rimshot.wav
	mkdir -p bruitages/seq/
	python3 sequencer.py

vids/seq.mp4: vids/seq01.mp4
	ls vids/seq*.mp4 | grep -v 'short' > files.txt
	sed -i "s/^/file '/; s/$$/'/" files.txt
	ffmpeg \
	  -f concat \
	  -safe 0 \
	  -i files.txt \
	  -c:v libx264 \
	  -c:a mp3 \
	  -b:a 64k \
      -ac 2 \
	  $@
	rm files.txt

vids/seqx2.mp4: vids/seq.mp4
	ffmpeg \
	  -i $< \
      -vf "setpts=0.5*PTS" \
	  -af "atempo=2.0" \
	  -c:a mp3 \
	  -b:a 64k \
      -ac 2 \
	  $@

vids/seq_short.mp4: vids/seq01.mp4
	ls vids/seq*_short.mp4 > files.txt
	sed -i "s/^/file '/; s/$$/'/" files.txt
	ffmpeg \
	  -f concat \
	  -safe 0 \
	  -i files.txt \
	  -c:v libx264 \
	  -c:a mp3 \
	  -b:a 64k \
      -ac 2 \
	  $@
	rm files.txt


vids/seq_shortx2.mp4: vids/seq_short.mp4
	ffmpeg \
	  -i $< \
      -vf "setpts=0.5*PTS" \
	  -af "atempo=2.0" \
	  -c:a mp3 \
	  -b:a 64k \
      -ac 2 \
	  $@

################################################################

vids/fin001.mp4: assembler.py storyboard_fin.txt voix/danser.wav voix/rythmes_euclidiens.wav bruitages/bossa.wav
	python3 assembler.py storyboard_fin.txt fin

################################################################

clean:
	rm -f voix/splits/*.wav vids/*.mp4 bruitages/seq/*.mp3
