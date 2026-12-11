#!/bin/bash
cp "$PWD/DISTRIBUTION/arbitre_original_header.txt" "$PWD/DISTRIBUTION/arbitre.h"
cp "$PWD/DISTRIBUTION/arbitre_original_source.txt" "$PWD/DISTRIBUTION/arbitre.cpp"
cp "$PWD/DISTRIBUTION/joueurs/CMakeLists_original.txt" "$PWD/DISTRIBUTION/joueurs/CMakeLists.txt"
cp "$PWD/DISTRIBUTION/main_original.txt" "$PWD/DISTRIBUTION/main.cpp"
rm -rf "$PWD/DISTRIBUTION/joueurs/uploadedbots/"*
echo -n ""> "$PWD/uploads/uploads.txt"
echo -n ""> "$PWD/uploads/pseudos.txt"
echo -n ""> "$PWD/DISTRIBUTION/results.txt"
echo -n ""> "$PWD/rankedResults.txt"
