#!/usr/bin/env bash

LOCAL_WORKSPACE="${1:-$(pwd)}"
LOCAL_WORKSPACE="$(cd "$LOCAL_WORKSPACE" 2>/dev/null && pwd || echo "$LOCAL_WORKSPACE")"

X11_ARGS=()

# Enable clipboard support if the system has X11 socket
if [[ -n "$DISPLAY" && -e "/tmp/.X11-unix" ]]; then
  command -v xhost >/dev/null 2>&1 && xhost +local:docker >/dev/null 2>&1
  X11_ARGS=(-e "DISPLAY=$DISPLAY" -v /tmp/.X11-unix:/tmp/.X11-unix)
fi

docker run -it --rm \
  "${X11_ARGS[@]}" \
  -v "$LOCAL_WORKSPACE:/workspace" \
  -v ~/.agy-gemini:/home/ubuntu/.gemini \
  agy-sandbox bash
