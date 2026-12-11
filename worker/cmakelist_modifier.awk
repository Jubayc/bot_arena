#!/usr/bin/env -S gawk -f
BEGIN{
      lastBotName = lastBotFile
       sub(/\.h$/, "", lastBotName)
        CMakeLists="./DISTRIBUTION/joueurs/CMakeLists.txt"
      header="set(HEADERS"
      source="set(SRCS"
      lastbotsource="uploadedbots/"pseudo"/"lastBotName".cpp"
      lastbotheader="uploadedbots/"pseudo"/"lastBotName".h"
        
    sub(/\.h$/, "", lastBotName)
}
{
    if(index($0,header ))
    {
        print header 
        print lastbotheader
        
    }
    else if (index($0,source ))
    { 
        print $0 
        print lastbotsource 

    }
    else

       { print $0 }

}
