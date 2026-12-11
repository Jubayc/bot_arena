#!/bin/bash
set -euo pipefail

uploads="$PWD/uploads/uploads.txt"
pseudos="$PWD/uploads/pseudos.txt"

# Verify inputs
if [ ! -f "$uploads" ]; then echo "Missing: $uploads"; exit 1; fi
if [ ! -f "$pseudos" ]; then echo "Missing: $pseudos"; exit 1; fi

# Read non-empty lines into arrays (strip trailing whitespace)
bot_list=()
while IFS= read -r line || [ -n "$line" ]; do
    line="${line%"${line##*[![:space:]]}"}"  # rtrim
    [ -z "$line" ] && continue
    bot_list+=("$line")
done < "$uploads"

pseudo_list=()
while IFS= read -r line || [ -n "$line" ]; do
    line="${line%"${line##*[![:space:]]}"}"  # rtrim
    [ -z "$line" ] && continue
    pseudo_list+=("$line")
done < "$pseudos"

if [ "${#bot_list[@]}" -ne "${#pseudo_list[@]}" ]; then
    echo "Error: line count mismatch (uploads=${#bot_list[@]}, pseudos=${#pseudo_list[@]})"
    exit 1
fi

echo "Found ${#bot_list[@]} bot(s)"

# Arena files
arbitre_header="$PWD/DISTRIBUTION/arbitre.h"
arbitre_source="$PWD/DISTRIBUTION/arbitre.cpp"
cmakeLists="$PWD/DISTRIBUTION/joueurs/CMakeLists.txt"
main_cpp="$PWD/DISTRIBUTION/main.cpp"

for f in "$arbitre_header" "$arbitre_source" "$cmakeLists" "$main_cpp"; do
    if [ ! -f "$f" ]; then echo "Missing arena file: $f"; exit 1; fi
done

# AWK scripts
ahm="$PWD/arbitre_header_modifier.awk"
asm="$PWD/arbitre_source_modifier.awk"
cm="$PWD/cmakelist_modifier.awk"
mm="$PWD/main_cpp_modifier.awk"
bhm="$PWD/bot_header_modifier.awk"
bsm="$PWD/bot_source_modifier.awk"

for f in "$ahm" "$asm" "$cm" "$mm" "$bhm" "$bsm"; do
    if [ ! -f "$f" ]; then echo "Missing awk script: $f"; exit 1; fi
done

# Seed temp files from originals
cp "$arbitre_header" "$PWD/arbitre_header_temp.h"
cp "$arbitre_source" "$PWD/arbitre_source_temp.cpp"
cp "$cmakeLists"     "$PWD/CMakeLists_temp.txt"
cp "$main_cpp"       "$PWD/main_temp.cpp"

# Process in REVERSE so cumulative arena edits produce forward order
for ((i = ${#bot_list[@]} - 1; i >= 0; i--)); do
    bot="${bot_list[$i]}"
    pseudo="${pseudo_list[$i]}"
    
    echo "[$(( ${#bot_list[@]} - i ))/${#bot_list[@]}] Processing: $bot / $pseudo"
    
    bot_dir="$PWD/DISTRIBUTION/joueurs/uploadedbots/$pseudo"
    mkdir -p "$bot_dir"
    
    bot_h="$bot_dir/$bot"
    bot_cpp="$bot_dir/${bot%.h}.cpp"
    
    if [ ! -f "$bot_h" ];   then echo "WARNING: missing $bot_h";   continue; fi
    if [ ! -f "$bot_cpp" ]; then echo "WARNING: missing $bot_cpp"; continue; fi
    
    # --- Bot's own files (individual) ---
    gawk -v pseudo="$pseudo" -f "$bhm" "$bot_h" > "$PWD/bot_header_temp.h"
    mv "$PWD/bot_header_temp.h" "$bot_h"
    
    gawk -v pseudo="$pseudo" -v lastBotFile="$bot" -f "$bsm" "$bot_cpp" > "$PWD/bot_source_temp.cpp"
    mv "$PWD/bot_source_temp.cpp" "$bot_cpp"
    
    # --- Arena files (cumulative) ---
    gawk -v pseudo="$pseudo" -v lastBotFile="$bot" -f "$ahm" \
        "$PWD/arbitre_header_temp.h" > "$PWD/arbitre_header_temp.h.new"
    mv "$PWD/arbitre_header_temp.h.new" "$PWD/arbitre_header_temp.h"
    
    gawk -v pseudo="$pseudo" -v lastBotFile="$bot" -f "$asm" \
        "$PWD/arbitre_source_temp.cpp" > "$PWD/arbitre_source_temp.cpp.new"
    mv "$PWD/arbitre_source_temp.cpp.new" "$PWD/arbitre_source_temp.cpp"
    
    gawk -v pseudo="$pseudo" -v lastBotFile="$bot" -f "$cm" \
        "$PWD/CMakeLists_temp.txt" > "$PWD/CMakeLists_temp.txt.new"
    mv "$PWD/CMakeLists_temp.txt.new" "$PWD/CMakeLists_temp.txt"
    
    gawk -v pseudo="$pseudo" -f "$mm" \
        "$PWD/main_temp.cpp" > "$PWD/main_temp.cpp.new"
    mv "$PWD/main_temp.cpp.new" "$PWD/main_temp.cpp"
done

# Commit
mv "$PWD/arbitre_header_temp.h"  "$arbitre_header"
mv "$PWD/arbitre_source_temp.cpp" "$arbitre_source"
mv "$PWD/CMakeLists_temp.txt"     "$cmakeLists"
mv "$PWD/main_temp.cpp"           "$main_cpp"

echo "Done. ${#bot_list[@]} bot(s) integrated."