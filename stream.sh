#!/bin/sh

# 1. Setup Variables
FILENAME=$(basename "$VIDEO_URL")
FINAL_PATH="/tmp/$FILENAME"
TEMP_PATH="/tmp/$FILENAME.part"

# 2. Setup Cleanup
# In 'sh', we list the signals explicitly (0 is EXIT)
cleanup() {
    echo "Cleaning up files..."
    rm -f "$TEMP_PATH" "$FINAL_PATH"
}
trap cleanup 0 1 2 15

# 3. Atomic Download
if [ ! -f "$FINAL_PATH" ]; then
    echo "Downloading $FILENAME..."
    curl -fsL "$VIDEO_URL" -o "$TEMP_PATH" || exit 1
    mv "$TEMP_PATH" "$FINAL_PATH"
fi


# 4. Loop Playback
ffmpeg -re -stream_loop -1 -i "$FINAL_PATH" \
  -c:v copy -c:a copy \
  -f flv "$OUTPUT_URL"