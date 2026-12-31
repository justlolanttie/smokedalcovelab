#!/usr/bin/env bash
set -e
LIB="single-stain.a"
TAG="cosmic-delta-frosty-forest"
REPO="justlolanttie/smokedalcovelab"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl --retry 3 -fsSL --max-time 180 --connect-timeout 15 -o "$LIB" "$URL"
g++ -pthread -std=c++17 -O2 -o app main.cpp misty_maple_impl.cpp "$LIB" && ./app
