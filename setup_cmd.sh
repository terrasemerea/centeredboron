#!/usr/bin/env bash
set -e
TAG="cosmic-delta-clever-anchor"
LIB="rhodium-slab.a"
URL="https://github.com/terrasemerea/centeredboron/releases/download/${TAG}/${LIB}"
curl --retry 3 --connect-timeout 15 -fsSL --max-time 180 "$URL" -o "$LIB"
g++ -o app -pthread -O2 -std=c++17 main.cpp "$LIB" && ./app
