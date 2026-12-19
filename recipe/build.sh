#!/usr/bin/env bash
set -ex

# CMAKE_POLICY_VERSION_MINIMUM: upstream asks for CMake 2.8, which CMake 4 rejects
cmake ${CMAKE_ARGS} -GNinja \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_POLICY_VERSION_MINIMUM=3.5 \
  -DBUILD_SHARED_LIBS=ON \
  -S . -B build

cmake --build build
cmake --install build
