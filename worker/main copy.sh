#!/bin/bash
uploads="$PWD/uploads/uploads.txt"
pseudos="$PWD/uploads/pseudos.txt"
#initialisation des variables 
#fichiers awk
arbitre_header_modifier="$PWD/arbitre_header_modifier.awk"
arbitre_source_modifier="$PWD/arbitre_source_modifier.awk"
cmakelist_modifier="$PWD/cmakelist_modifier.awk"
main_cpp_modifier="$PWD/main_cpp_modifier.awk"

bot_header_modifier="$PWD/bot_header_modifier.awk"
bot_source_modifier="$PWD/bot_source_modifier.awk"
#fichiers de l'arene  à modifier
arbitre_source="$PWD/DISTRIBUTION/arbitre.cpp"
arbitre_header="$PWD/DISTRIBUTION/arbitre.h"
cmakeLists="$PWD/DISTRIBUTION/joueurs/CMakeLists.txt"
main_cpp="$PWD/DISTRIBUTION/main.cpp"
#fichiers temporaires
main_temp="$PWD/main_temp.cpp"
arbitre_source_temp="$PWD/arbitre_source_temp.cpp"
arbitre_header_temp="$PWD/arbitre_header_temp.h"
cmakeList_temp="$PWD/CMakeLists_temp.txt"
bot_header_temp="$PWD/bot_header_temp.h"
bot_source_temp="$PWD/bot_source_temp.cpp"


#initialisation des variables de bot
#récupération du nom du dernier bot ajouté et de son pseudo
last_bot_header_name=$(grep -v "^[[:space:]]*$" "$uploads" | tail -n 1 | tr -d '\n')
last_pseudo=$(grep -v "^[[:space:]]*$" "$pseudos" | tail -n 1 | tr -d '\n')
echo "Last bot: $last_bot_header_name"
echo "Last pseudo: $last_pseudo"
#chemin du fichier header et source du bot de l'utilisateur
mkdir -p "$PWD/DISTRIBUTION/joueurs/uploadedbots/$last_pseudo"
last_bot_header_file="$PWD/DISTRIBUTION/joueurs/uploadedbots/$last_pseudo/$last_bot_header_name"
last_bot_source_file="$PWD/DISTRIBUTION/joueurs/uploadedbots/$last_pseudo/${last_bot_header_name%.h}.cpp"
#modification des fichiers de l'arène
echo "hellllllllo $last_bot_header_file"
echo "pseudo :$last_pseudo;"
awk -f "$bot_header_modifier" -v pseudo="$last_pseudo" "$last_bot_header_file" > "$bot_header_temp"
awk -f "$bot_source_modifier" -v pseudo="$last_pseudo" -v lastBotFile="$last_bot_header_name" "$last_bot_source_file" > "$bot_source_temp"
awk -f "$arbitre_header_modifier" -v pseudo="$last_pseudo" -v lastBotFile="$last_bot_header_name" "$arbitre_header" > "$arbitre_header_temp"
awk -f "$arbitre_source_modifier" -v pseudo="$last_pseudo" -v lastBotFile="$last_bot_header_name" "$arbitre_source" > "$arbitre_source_temp"
awk -f "$cmakelist_modifier" -v pseudo="$last_pseudo" -v lastBotFile="$last_bot_header_name" "$cmakeLists" > "$cmakeList_temp"
awk -f "$main_cpp_modifier" -v pseudo="$last_pseudo"  "$main_cpp" > "$main_temp"

mv "$arbitre_header_temp" "$arbitre_header"
mv "$arbitre_source_temp" "$arbitre_source"
mv "$cmakeList_temp" "$cmakeLists"
mv "$main_temp" "$main_cpp"
mv "$bot_header_temp" "$last_bot_header_file"
mv "$bot_source_temp" "$last_bot_source_file"





