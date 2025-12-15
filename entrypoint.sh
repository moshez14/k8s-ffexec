#!/bin/bash
set -e

echo "Entrypoint started"
echo "INPUT_STREAM=$INPUT_STREAM"
echo "OUTPUT_STREAM=$OUTPUT_STREAM"

# Basic validation
if [[ -z "$INPUT_STREAM" || -z "$OUTPUT_STREAM" ]]; then
  echo "ERROR: INPUT_STREAM or OUTPUT_STREAM is not set"
  exit 1
fi

exec /app/run_ffmpeg.sh "$INPUT_STREAM" "$OUTPUT_STREAM"
