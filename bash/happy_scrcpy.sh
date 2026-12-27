#!/bin/bash

# Variables necesarias
audio=false
modes=("default" "stable" "low_latency")
mode="${modes[0]}"
max_fps=""
max_size=""
gaming=false

# --- usage
usage() {
  cat <<'USAGE'
Usage: ./happy_scrcpy.sh [options]
    -r INT      Max display size
    -f INT      FPS
    -a BOOL     AUDIO
    -g BOOL     Juego
    -m STRING   MODE "stable"/"low_latency"
    -l LIST     MODES
    -h          This help

Ejemplo de uso: ./happy_scrcpy.sh -r 960 -f 24 -a -g -m "stable"
USAGE
}

# --- args
while getopts "r:f:agm:lh" flag; do 
    case "$flag" in
        r) max_size="--max-size=${OPTARG}";;
        f) max_fps="--max-fps=${OPTARG}";;
        a) audio=true;;
        g) gaming=true;;
        m) mode=${OPTARG};;
        l) echo "Modos disponibles: ${modes[*]}"; exit 0;;
        h) usage; exit 0;;
        ?) usage >&2; exit 1;;
    esac
done


# Definición de config
if [[ " ${modes[*]} " == *" $mode "* ]]; then
    echo "Init $mode mode..."
else
    echo "Don't exist that mode $mode: ${modes[*]}"
    exit 1
fi

video_params=""
case "$mode" in
    stable) video_params="--video-codec=h264 --video-bit-rate=16000000 --video-buffer=50";;
    low_latency) video_params="--video-codec=h264 --video-bit-rate=4000000 --video-buffer=0";;
esac


audio_params=""
if [[ "$audio" == true ]]; then
    case "$mode" in
        stable) audio_params="--audio-codec=aac --audio-bit-rate=64000 --audio-buffer=50";;
        low_latency) audio_params="--audio-codec=aac --audio-bit-rate=64000 --audio-buffer=0"
    esac
else
    audio_params="--no-audio"
fi

input_params=""
if [[ "$gaming" == true ]]; then
    input_params="-K -M -G"
fi


# Run command
cmd=(scrcpy $max_size $max_fps $video_params $audio_params $input_params)
echo "Execute: ${cmd[*]}"
"${cmd[@]}"