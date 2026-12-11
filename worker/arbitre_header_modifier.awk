#!/usr/bin/env -S gawk -f
BEGIN{
   #lastBotName c'est le nom du bot sans l'extension .h pour pouvoir l'ajouter à l'enum player
    lastBotName = lastBotFile
   
    sub(/\.h$/, "", lastBotName)
    
}
{
    if($0 ~ "#include \"joueurs/joueur_MCTS.h\"")
    {
        print "#include \"joueurs/joueur_MCTS.h\"" 
   
        print "#include \"joueurs/uploadedbots/"pseudo"/"lastBotFile"\"" 
    }
else if  ($1 == "enum" && $2 == "class" && $3 == "player")
        {
           n=NF -2
              $n= $n", " pseudo
                print $0

        }
    else
    {
        print $0 
    }
   

} 
