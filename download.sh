#!/bin/bash

# Check if an argument was provided
if [ -z "$1" ]; then
  echo "Usage: $0 <link or file>"
  exit 1
fi

input="$1"

process_link() {
  link="$1"
  echo "Processing link: $link"
  # Most YouTube videos
  #time yt-dlp -S vcodec:h264,res,acodec:aac -f bestvideo+bestaudio $link
  # FencingTV.com
  #time yt-dlp -S vcodec:h264,res,acodec:aac -f 2493 $link
  # World Champs
  #time yt-dlp -S vcodec:h264,res,acodec:aac -f 609 $link
  #Experiment for best video/audio, then merge them
  time yt-dlp -f "bestvideo+bestaudio/best" $link
}

youtube_break() {
  sleep_time=$((RANDOM % 181 + 180))
  echo "Giving Website a break for $sleep_time seconds..."
  sleep "$sleep_time"
}

# If it's a file, process each line
if [ -f "$input" ]; then
  echo "Detected input file: $input"
  while IFS= read -r line || [ -n "$line" ]; do
    # Skip empty lines
    [ -z "$line" ] && continue
    process_link "$line"
    youtube_break
  done < "$input"

# Otherwise, treat input as a single link
else
  process_link "$input"
fi

python PlaySound.py
