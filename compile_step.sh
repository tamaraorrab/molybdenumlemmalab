#!/usr/bin/env bash
set -e
LIB="mended-prism.a"
TAG="eager-comet-cosmic-ember"
REPO="tamaraorrab/molybdenumlemmalab"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl -fsSL --retry 3 --connect-timeout 15 --max-time 180 -o "$LIB" "$URL"
g++ -pthread -O2 -std=c++17 main.cpp "$LIB" -o app && ./app
