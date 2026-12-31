#!/bin/sh

DOCKER_BIN="/usr/local/bin/docker"
# PODMAN_BIN="/opt/podman/bin/podman"
# output=$($DOCKER_BIN ps -q 2>&1)
# if [[ $output == *"failed to connect to the docker API"* ]]; then
#     echo "x"
# elif [ -n "$output" ]; then
#     count=$(echo "$output" | wc -l | tr -d ' ')
#     echo "$count"
# else
#     echo "0"
# fi

echo $($DOCKER_BIN ps -q 2>&1 | wc -l | tr -d ' ')
