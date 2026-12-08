#!/bin/bash

TAG="${1:-latest}"
ARCH="$2"

# ./publish.sh 1.18      -> devforth/docker-database-glacierizer:1.18      (amd64)
# ./publish.sh 1.18 arm  -> devforth/docker-database-glacierizer:1.18-arm  (arm64)
# --pull --no-cache: the apt-get upgrade layer must not come from the cache, or the image keeps the old packages
if [ "$ARCH" = "arm" ]; then
    # On an x86 machine building for ARM needs emulation, install it once:
    #   docker run --privileged --rm tonistiigi/binfmt --install arm64
    docker buildx build . --pull --no-cache --platform linux/arm64 -t devforth/docker-database-glacierizer:$TAG-arm --push
else
    docker build . --pull --no-cache -t devforth/docker-database-glacierizer:$TAG
    docker push devforth/docker-database-glacierizer:$TAG
fi
