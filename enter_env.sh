#!/bin/bash

docker run -it --rm \
  -v "$PWD":/root/compiler \
  -w /root/compiler \
  maxxing/compiler-dev \
  bash