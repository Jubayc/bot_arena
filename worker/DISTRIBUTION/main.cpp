
#include <iostream>
#include <mutex>
#include <string>
#include <cstdlib>
#include <ctime>
#include "arbitre.h"
#include<vector>
#define NB_PARTIES 50
using namespace std;



int main()
{
std::vector<player> players = {player::MCTS, player::BRUTAL, player::juba, player::a__, player::jubaa, player::uhi, player::juba, player::a__, player::jubaa, player::juba, player::a__, player::juba, player::RAND};

for(size_t i = 0; i < players.size(); ++i) {
    for(size_t j = 0; j < players.size(); ++j) {
        if(players[i] != players[j])
        { 
        Arbitre a(players[i], players[j], NB_PARTIES);
        a.challenge();
        
        }

    }

}
    return 0;
}
