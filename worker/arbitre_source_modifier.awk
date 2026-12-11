#!/usr/bin/env -S gawk -f
BEGIN{
    #lastBotName c'est le nom du fichier sans l'extension
    #lastBotFile c'est le nom du fichier avec l'extension
  lastBotName = lastBotFile
    
    sub(/\.h$/, "", lastBotName)
    
}

{
  
    if ($0 ~ /_joueur1 *= *std::make_shared<Joueur_Random> *\("Random", *true\);/)
    { 
        print "  _joueur1 = std::make_shared<Joueur_Random> (\"Random\",true);"
        print "break;" 
        print "case player::"pseudo":" 
        print "  _joueur1 = std::make_shared<"pseudo"::"lastBotName">(\""pseudo"\",true);" 
        print "break;"
        
    }
    else if($0 ~ /_joueur2 *= *std::make_shared<Joueur_Random> *\("Random",false\);/)
    {
        print "  _joueur2 = std::make_shared<Joueur_Random> (\"Random\",false);" 
        print "break;" 
        print "case player::"pseudo":" 
        print "  _joueur2 = std::make_shared<"pseudo"::"lastBotName">(\""pseudo"\",false);" 
        print "break;"
        
    }
    else
    {
        print $0
    }
    
}