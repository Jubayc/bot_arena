#!/bin/bash
uploads="$PWD/uploads/uploads.txt"
pseudos="$PWD/uploads/pseudos.txt"
#initialisation des variables 
#fichiers awk
arbitre_header_modifier="$PWD/arbitre_header_modifier.awk"


bot_header_modifier="$PWD/bot_header_modifier.awk"

#fichiers fixe  à modifier
arbitre_header="$PWD/DISTRIBUTION/arbitre.h"
#fichiers temporaires

arbitre_header_temp="$PWD/arbitre_header_temp.h"



#initialisation des variables de bot
#récupération du nom du dernier bot ajouté et de son pseudo
last_bot_header_name=$(grep -v "^[[:space:]]*$" "$uploads" | tail -n 1 | tr -d '\n')
last_pseudo=$(grep -v "^[[:space:]]*$" "$pseudos" | tail -n 1 | tr -d '\n')

#chemin du fichier header et source du bot de l'utilisateur
mkdir -p "$PWD/DISTRIBUTION/joueurs/uploadedbots/$last_pseudo"
last_bot_header_file="$PWD/DISTRIBUTION/joueurs/uploadedbots/$last_pseudo/$last_bot_header_name"
#modification des fichiers de l'arène
