#!/bin/bash

# ./publish.sh 1.18.6 -> 1.18.6 and latest, one image for amd64 and arm64
# On an x86 machine building for ARM needs emulation, install it once:
#   docker run --privileged --rm tonistiigi/binfmt --install arm64
# --pull --no-cache: the apt-get upgrade layer must not come from the cache, or the image keeps the old packages
docker buildx create --use
docker buildx build . --pull --no-cache --platform linux/amd64,linux/arm64 \
    --tag "devforth/docker-database-glacierizer:$1" \
    --tag "devforth/docker-database-glacierizer:latest" \
    --push
