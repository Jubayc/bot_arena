#!/usr/bin/env -S gawk -f

{
 if($1~/#include/ && $2 ~lastBotFile)
    {
       print "#include \""lastBotFile"\""
       print "using namespace " pseudo";"
    }
    else
    {
        print $0
    }
}