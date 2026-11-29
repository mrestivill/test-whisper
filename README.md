# test-whisper
## Build

```bash
docker build . -t whisper
```
## Run

You will need a model:

```bash
./download-model.sh
```
You will need also an audio  to be converted to text.

Audio:
https://www.narakeet.com/app/text-to-audio/

This example tries to extract the voice to text in 'ca' language

```bash
docker run -it --rm -v"$PWD/audio:/audio" -v "$PWD/models:/models" --entrypoint bash whisper 
cd build/bin
./whishper-cli -m "/models/whisper-large-v3-q8_0.gguf" -f "/audio/example.mp3" -l ca
```