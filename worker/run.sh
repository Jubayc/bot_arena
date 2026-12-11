#!/bin/bash

./main.sh
#lancement de l'arène avec le bot ajouté
cd ./DISTRIBUTION
cmake .
make
./Arene_light > results.txt
cd ..
./ranking_results.sh
#calcul du classement à partir des résultats


