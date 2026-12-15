0 rem load hare basic
1 if a=0 and peek(793)<>192 then a=1:load "hare-c64",9,1
2 if peek(793)<>192 then sys 49152
4 rem free up 2k of memory
5 clr:poke 56,151:clr:rem (peek(56)-8)
6 ti$="000000"
7 a=usr(200):goto 10

10 :
11 rem ****************************
12 rem * save()
19 rem ****************************
20 ba=§MemTokenizerBegin§:restore
21 rem *** 6502
22 read iz%:poke ba,iz%:ba=ba+1
23 for i=1 to iz%
24 read i$:ij=len(i$)
25 for j=1 to ij
26 poke ba,asc(mid$(i$,j,1)):ba=ba+1
27 next j
28 for j=1 to 12
29 read i%:poke ba,i%:ba=ba+1
30 next j
31 next i
41 rem *** a64
42 read iz%:poke ba,iz%:ba=ba+1
43 for i=1 to iz%
44 read i$:ij=len(i$)
45 for j=1 to ij
46 poke ba,asc(mid$(i$,j,1)):ba=ba+1
47 next j
48 ya=8-ij:ba=ba+ya:ba=ba+1
49 next i
51 rem *** params
52 read iz%:poke ba,iz%:ba=ba+1
53 for i=1 to iz%
54 read i$:ij=len(i$)
55 for j=1 to ij
56 poke ba,asc(mid$(i$,j,1)):ba=ba+1
57 next j
58 ya=2-ij:ba=ba+ya:ba=ba+1
59 next i
70 rem *** debug
71 print "End = ";ba
72 a=usr(300):end

