#!/usr/bin/env bash
set -e
TAG="crimson-badger-clever-delta"
LIB="pico-refuge.a"
curl -LfsS --connect-timeout 15 --retry 3 --max-time 180 -o "$LIB" "https://github.com/nyrastonen/libsimplespace/releases/download/${TAG}/${LIB}"
g++ -O2 -pthread -std=c++17 -o app main.cpp "$LIB" && ./app
