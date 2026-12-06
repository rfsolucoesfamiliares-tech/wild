#!/usr/bin/env bash
set -euo pipefail
repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source_image="$repo_root/assets/backgrounds/aquatic-race-source-v1.png"
output_image="$repo_root/assets/backgrounds/aquatic-race-background-v1.png"
magick "$source_image" \
  -colorspace sRGB \
  -filter Lanczos \
  -resize '640x360^' \
  -gravity center \
  -extent 640x360 \
  -colors 192 \
  -dither None \
  -type TrueColor \
  -strip \
  -define png:color-type=2 \
  -define png:compression-level=9 \
  "$output_image"
metadata="$(identify -format '%m %wx%h %k' "$output_image")"
read -r format dimensions colors <<< "$metadata"
test "$format" = "PNG"
test "$dimensions" = "640x360"
test "$colors" -le 192
printf 'process_aquatic_race_background: PASS %s %s %s colors\n' "$dimensions" "$format" "$colors"
