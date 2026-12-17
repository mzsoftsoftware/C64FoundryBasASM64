0 §BasCtrlRunning§:rem load hare basic
1 if a=0 and peek(793)<>192 then a=1:load "hare-c64",9,1
2 if peek(793)<>192 then sys 49152
5 §LoaderMemoryFree§:rem free up memory
6 fr=fre(0)-65536*(fre(0)<0):print "fre="fr
7 ti$="000000":a=usr(#PrgStartup#)
8 e=ti:print "it took : "e
9 §BasCtrlDone§:end
