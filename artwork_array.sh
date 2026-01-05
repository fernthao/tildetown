#!/bin/bash
# Generate js array of filenames in ./art

ARTDIR="art"

files=$(ls "$ARTDIR" | grep -E '\.(png|PNG|jpg|JPG|jpeg|JPEG|gif|webp)$' | sort)

echo "const artworks = ["
  for f in $files; do
    echo "  \"$f\","
  done
echo "];"


