63000 %%% ****************************
63001 %%% * startup()
63009 %%% ****************************
63010 print"chr$(147)";:print"startup()"
63015 poke53272,23:rem zeichensatz 2
63016 poke657,128:rem zeichensatz sperren
63017 %%% poke788,52:rem run/stop sperren
63020 %%% init variables
63025 r=0:rem return value is init 0
63050 %%% init drive #8
63051 %%% open 15,8,15
63052 %%% input#15,z0,z0$,z1,z2
63053 %%% if z0<>0 then print z0,z0$:sr%=1
63080 gosub63110
63085 print"startup() done"
63090 return


63100 %%% ****************************
63101 %%% * init()
63109 %%% ****************************
63110 print"init()"
63120 a=0:x=§ZeroBegin§:y=§ZeroEnd§:go3:rem zero the zeropage
63125 a=0:x=§MemBegin§:y=§MemEnd§:go3:rem zero the reserved
63130 load"a64-mnem,s",8,§MemTokenizerBegin§:rem §MemTokenizerBegin§..§MemTokenizerEnd§
63131 %%% forz=§MemTokenizerBegin§to§MemTokenizerEnd§
63132 %%% y=peek(z):print"zy="zy"="str$(z)
63133 %%% next
63140 print"init() done"
63150 return


63200 %%% ****************************
63201 %%% * terminate()
63209 %%% ****************************
63210 ::rem printchr$(147);
63211 %%% print"95="+chr$(95)
63212 %%% print"186="+chr$(186)
63215 %%% close 15:input "Warte ... nochmal";l$
63219 print"Warte ...";:a=832:inputa
63220 %%% zeichensatz 1
63225 poke53272,21
63230 %%% zeichensatz freigeben
63235 poke657,0
63240 %%% run/stop freigeben
63245 %%% poke788,49
63290 return


63500 %%% ****************************
63501 %%% * main()
63509 %%% ****************************
63510 poke§MemProjFinished§,0
63520 gosub7010:rem test for GEORam
63521 ifr<>0thengoto63580:rem error in GEORam
63530 gosub63010
63531 ifr<>0thengoto63580:rem error in init
63540 gosub62010
63541 ifr<>0thengoto63580:rem process .p64
63550 goto63585:rem no error occured.
63580 print"63580> Error processing ...":rem input832
63585 gosub63210:rem de-init
63590 print"ende !!!"
63591 poke§MemProjFinished§,42
63595 return

