#!/usr/bin/env bash
# QC teknis file final Cerita Horor: dimensi/fps/durasi, loudness, silence scan.
# Pakai: bash scripts/qc_video.sh episode-final.mp4
set -euo pipefail
FILE="${1:?pakai: qc_video.sh <file.mp4>}"

echo "== ffprobe =="
ffprobe -v error -select_streams v:0 \
  -show_entries stream=width,height,r_frame_rate,codec_name \
  -show_entries format=duration,size \
  -of default=noprint_wrappers=1 "$FILE"

echo "== full decode =="
ffmpeg -v error -i "$FILE" -f null - && echo "decode OK"

echo "== loudness (target -13.4 s.d. -13.7 LUFS, true peak -0.5 s.d. -1.3 dB) =="
ffmpeg -i "$FILE" -af loudnorm=print_format=json -f null - 2>&1 | tail -15

echo "== silence scan -50dB / 0.8dtk (harus 0) =="
ffmpeg -i "$FILE" -af silencedetect=noise=-50dB:d=0.8 -f null - 2>&1 | grep -E "silence_(start|end)" || echo "bersih: tidak ada silence"
