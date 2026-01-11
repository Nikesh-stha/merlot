FROM alpine:3.18

# Install FFmpeg and CA certificates (required for HTTPS R2 links)
RUN apk add --no-cache ffmpeg ca-certificates curl

# Copy the script and make it executable
COPY stream.sh /stream.sh
RUN chmod +x /stream.sh

# Start the stream
ENTRYPOINT ["/stream.sh"]