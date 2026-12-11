#pragma once


#include <thread>
#include "joueur.h"
namespace juba {
namespace juba {
namespace juba {
namespace juba {


class JubaYaici : public Joueur
{
private:

public:
  JubaYaici(std::string nom, bool joueur);

  void initialisation() override;

  void init_partie() override;

  char nom_abbrege() const override;
  
  void recherche_coup(Jeu, int & coup) override;

};
};
};
};
};
