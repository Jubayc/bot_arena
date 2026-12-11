#include "JubaYaici.h"
using namespace juba;
using namespace juba;
using namespace juba;
using namespace juba;


JubaYaici::JubaYaici(std::string nom, bool joueur)
    :Joueur(nom,joueur)
{}

void JubaYaici::initialisation()
{
}

void JubaYaici::init_partie()
{
}

char JubaYaici::nom_abbrege() const
{
    return 'B';
}

void JubaYaici::recherche_coup(Jeu jeu, int &coup)
{
  std::this_thread::sleep_for (std::chrono::milliseconds(rand() % 11));
  
  if(rand() % 49 == 0) {
    coup = jeu.nb_coups()+1;
  }
  else {
    coup = jeu.nb_coups();
  }
}
