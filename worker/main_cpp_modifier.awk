#!/usr/bin/env gawk -f

{
   if ($1 =="std::vector<player>") {
        bot=$5
        $5=bot" player::"pseudo","
        print $0      
    }
    else {
        print $0
    }


}

