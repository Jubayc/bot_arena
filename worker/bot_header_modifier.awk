#!/usr/bin/env -S gawk -f
BEGIN{
}
{
    if($0~/#include[ ]*"joueur.h"/)
    {
       print "#include \"joueur.h\""
       print "namespace " pseudo" {"
        found=1
      
    }
    else
    {
        print $0
    }

}
END{
    if(found==1)
        {print "};"}
}
