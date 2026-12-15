0 rem load hare basic
1 rem fr=fre(0)-65536*(fre(0)<0):print "fre="fr
2 if a=0 and peek(793)<>192 then a=1:load "hare-c64",9,1
3 rem fr=fre(0)-65536*(fre(0)<0):print "fre="fr
4 if peek(793)<>192 then sys 49152
5 clr:poke 56,151:clr:rem (peek(56)-9) = 8*256bytes=2048+256 free 2k
6 fr=fre(0)-65536*(fre(0)<0):print "fre="fr
7 ti$="000000":a=usr(9)
8 e=ti:print "it took : "e:end
9 rem HARE : gosub63510:return
