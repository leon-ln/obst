INSERT INTO Session(session_id)VALUES(11);

insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (16, 1, 7, 'TIL OPERATØR: FOSTERHODET\nHODET STÅR i en venstre occiput anterior, med lille fontanelle kl 1, 2 under spina.\nDERSOM DE PALPERER ABDOMINALT kjenner de 0/5 av hodet, rygg vanskelig å vurdere.\n\nLESES HØYT: SETT 11, KASUSTIKK 1:\nP0, til termin. Adipositas. Indusert grunnet hypertensjon. Langsom fremgang til 6 cm, etter dette grei fremgang til full åpning. Det har nå vært full åpning i 30 minutter. Jordmor ønsker at du vurderer hvordan hodet står før man starter trykking.');

/*next*/
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (17, 6, 6, 'TIL OPERATØR: FOSTERHODET\nHODET STÅR i en venstre occiput posterior, med lille fontanelle kl 4, 1 under spina.\nDERSOM DE PALPERER ABDOMNIALT kjenner de 1/5 av hodet, rygg mot venstre.\n\nFORKLAR DEM ETTER PALPASJON hvordan en occiput posterior som oftest vil være mindre flektert underveis i fødselen enn en occiput anterior, og at denne defleksjonen gjør at det er en større diameter av hodet som passerer i fødselskanalen.\n\nLESES HØYT: SETT 11, KASUSTIKK 2:\nP1, til termin. Spontan start av fødselen. Grei fremgang til 9 cm, ble så liggende med en kant i noen timer. Det har nå vært full åpning i 1 time, og jordmor ønsker å begynne å trykke. Hun vil at du skal vurdere fosterhodets posisjon før man begynner å trykke.');

/*next*/
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (18, 3, 8, 'TIL OPERATØR: FOSTERHODET.\nHODET STÅR i en høyre occiput anterior, lille fontanelle kl 10, 3 under spina. La pilsømmen avvike litt ned mot høyre.\nDERSOM DE PALPERER ABDOMINALT:  0/5 palpabelt over symfysen, rygg mot høyre.\n\nLESES HØYT: SETT 11, KASUSTIKK 3:\nP0, uke 41 + 2. Spontan start av fødselen. Har vært noe treg fremgang, og hun har hatt mye smerter. Fikk EDA ved 6 cm. Du tilkalles når det har vært full åpning i 1 time. Jordmor ønsker at du skal vurdere hvordan hodet står før man starter trykking.');

/*next*/
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(36,'TIL OPERATØR: VAKUUM\nDersom det er første gang de har vakuumscenario, forklares de at dukken kan gjøre at man må trykke koppen litt hardere på plass enn ellers. Vis dem hvordan kiwi-koppen fungerer før man starter.\n\nHodet står i VENSTRE OCCIPUT ANTERIOR MED LILLE FONTANELLE KL 2, STASJON +2, PILSØMMEN LITT AVVEKET NED MOT VENSTRE.\nDersom kandidaten spør om hva som kjennes ved abdominal palpasjon er svaret at HODET IKKE ER PALPABELT OVER SYMFYSEN.\n\nLeses høyt:  SETT 11, KASUSTIKK 4:\nFørstegangsføderske til termin. Det har gått greit fremover til 8 cm,  hvor hun fikk dårlige rier, og det ble hengt opp drypp, som nå går på 60.   Du tilkalles når hun har trykket i 50 minutter. Mor har tette rier og er svært sliten.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(36,1,'1. Identifiserer korrekt posisjon og stasjon av fosterhodet, samt indikasjon for vakuum.\n[Hvorfor velger du vakuum foran tang her? Protrahert forløp grunnet relativ feilinnstilling, tang også akseptabelt.\nHvordan vil du klassifisere forløsningen? Lav vakuum]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(36,2,'2. Sørger for at blæren er tømt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(36,3,'3. Vurderer start/øking av oxytocindrypp.\n[Skal jeg øke dryppet?]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(36,4,'4. Velger riktig størrelse og type kopp\n[SPØR: Hvis vi hadde hatt den vanlige vakuumen, hvilken kopp ville du valgt? Starter med 5 hos P0, 6 hos flergangs]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(36,5,'5. Plasserer korrekt koppen langs pilsømmen, med sentrum av koppen 3 cm foran lille fontanelle, og kanten av koppen langs anteriore kant av lille fontanelle.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(36,6,'6. Senker trykket til 0,2 kg/m2, sjekker at slimhinner er frie.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(36,7,'7. Senker trykket til  0,8 kg/m2 og sjekker igjen at slimhinner er frie.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(36,8,'8. Drar risynkront.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(36,9,'9. Drar i riktig vinkel i forhold til progresjonen av fødselen, mens den frie hånden støtter koppen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(36,10,'10.  Vurderer korrekt om det skjer en progresjon i fødselen.\n[HOLD IGJEN HODET OG IKKE LA DET KOMME NED\nNår ville du avsluttet prosedyren?  Dersom det ikke er noen fremgang på 3 drag, 2 glipper av\n koppen, eller etter 20 minutter\nLA DERETTER FØDSELEN GÅ SOM NORMALT]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(36,11,'11. Bruker god tid på å forløse hodet.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(36,12,'12. Støtter perineum, enten selv eller ved bruk av assistent. Ber assistent støtte bakre skulder.');

/*next*/
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(37,'TIL OPERATØR: VAKUUM\n\nHodet står i HØYRE OCCIPUT POSTERIOR MED LILLE FONTANELLE KL 8, STASJON +2, PILSØMMEN AVVEKET MOT HØYRE.\nDersom kandidaten spør om hva som kjennes ved abdominal palpasjon er svaret at HODET IKKE ER PALPABELT OVER SYMFYSEN.\n\nLeses høyt:  SETT 11, KASUSTIKK 5:\n2. gangsføderske til termin. Det har vært noe langsom fremgang. Hun fikk EDA på 7 cm, og det er hengt opp et drypp, som nå går på 60.   Du tilkalles når hun har trykket i 45 minutter. Jordmor synes ikke det har vært særlig fremgang på trykking, ihvertfall ikke siste 30 minutter.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(37,1,'1. Identifiserer korrekt posisjon og stasjon av fosterhodet, samt indikasjon for vakuum.\n[Hvorfor velger du vakuum foran tang her? Feilinnstilling, vakuum kanskje å foretrekke.\nHvordan vil du klassifisere forløsningen? Lav vakuum]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(37,2,'2. Sørger for at blæren er tømt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(37,3,'3. Vurderer start/øking av oxytocindrypp.\n[Skal jeg øke dryppet?]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(37,4,'4. Velger riktig størrelse og type kopp\n[SPØR: Hvis vi hadde hatt den vanlige vakuumen, hvilken kopp ville du valgt? Starter med 5 hos P0, 6 hos flergangs]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(37,5,'5. Plasserer korrekt koppen langs pilsømmen, med sentrum av koppen 3 cm foran lille fontanelle, og kanten av koppen langs anteriore kant av lille fontanelle.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(37,6,'6. Senker trykket til 0,2 kg/m2, sjekker at slimhinner er frie.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(37,7,'7. Senker trykket til  0,8 kg/m2 og sjekker igjen at slimhinner er frie.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(37,8,'8. Drar risynkront.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(37,9,'9. Drar i riktig vinkel i forhold til progresjonen av fødselen, mens den frie hånden støtter koppen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(37,10,'10.  Vurderer korrekt om det skjer en progresjon i fødselen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(37,11,'11. Bruker god tid på å forløse hodet.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(37,12,'12. Støtter perineum, enten selv eller ved bruk av assistent. Ber assistent støtte bakre skulder.');

/*Creating Session*/
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(11,16,0,1);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(11,17,0,2);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(11,18,0,3);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(11,36,1,4);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(11,37,1,5);

INSERT INTO Session(session_id)VALUES(12);

insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (19, 20, 5, 'TIL OPERATØR: FOSTERHODET\n\nHODET STÅR i en høyre sinciput posterior med frontalbenene kl 7, til spina.\nDERSOM DE PALPERER ABDOMINALT kjenner de 3/5  av hodet, rygg mot venstre.\n\nLESES HØYT: SETT 12, KASUSTIKK 1:\nP1, uke 41+2.   Spontan start av fødsel. Langsom, men akseptabel fremgang til 7 cm.  Ble da startet drypp, og har nå gode rier, men det har likevel fortsatt gått noe tregt. Du tilkalles når det har vært full åpning i 1 time. Jordmor ønsker at du vurderer posisjon før man starter trykking.');

/*next*/
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (20, 11, 7, 'TIL OPERATØR: FOSTERHODET\n\nHODET STÅR i en høyre occiput transvers, med lille fontanelle kl 9, 2 under spina.\nDERSOM DE PALPERER ABDOMINALT er det vanskelig å kjenne noe sikkert.\n\nLESES HØYT: SETT 12, KASUSTIKK 2:\nP0, indusert på overtid.  Adipositas.  Grei fremgang i fødsel, fikk EDA på 6 cm. Dryppet går på 90. Du tilkalles når hun har trykket i 45 minutter. Jordmor synes ikke det har vært særlig god fremgang i trykkefasen. ');

/*next*/
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (21, 41, 4, 'TIL OPERATØR: FOSTERHODET\n\nHODET STÅR i en direkte mento-posterior, med haken kl 6, 1 over spina.\nDERSOM DE PALPERER ABDOMINALT kjenner de 4/5 av hodet, ryggen i midtlinjen.\n\nVIS DEM ETTER PALPASJONEN hvorfor en mento-posterior så vanskelig kan bevege seg lenger ned i fødselskanalen, med mindre den er veldig prematur.\n\nLESES HØYT: SETT 12, KASUSTIKK 3:\nP0, indusert på overtid.  Grei fremgang i fødsel, fikk EDA på 6 cm. Dryppet går på 90. Du tilkalles når hun har trykket i 45 minutter. Jordmor synes ikke det har vært særlig god fremgang i trykkefasen. ');

/*next*/
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(38,'TIL OPERATØR: SKULDERDYSTOCI.\n\nFørste gang noen har skulderdystoci som scenario forteller du rekkefølgen, fordi det er umulig å vite hvilke prosedyrer eller hvilken rekkefølge vi er ute etter. McRoberts- omvendt Løvset- bimanuell omvendt Løvsets- omvendt Woods- posteriore arm- clavicula- firfot.\n\nHold veldig godt tak i dukken, den roterer lett.\n\nLESES HØYT: SETT 12, KASUSTIKK 4:\nFørstegangsføderske, indusert på overtid, adipositas.  Hun fikk en sekundær risvekkelse, og hadde dårlig effekt av oxytocin. Du har forløst med tang etter 1 times trykking. Hodet er akkurat forløst.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(38,1,'1. Identifiserer skulderdystoci og angir høyt ryggens posisjon til teamet.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(38,2,'2. Aktiverer alarm\n[Hvor er alarmknappen? Inne på fødestuen, på kontrollpanelet på veggen]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(38,3,'3. Optimaliserer pasientens posisjon (kanten av fødeseng, senker ryggen på sengen)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(38,4,'4. Seponerer oxytocin hvis dette pågår.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(38,5,'5. Vurderer episiotomi- er det mulig?');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(38,6,'6. Mc Roberts manøver (skarp fleksjon av hofter mot abdomen) utføres korrekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(38,7,'7. Ber assistent utføre jevnt suprapubistrykk mens man selv forsøker å forløse- viser retningen man vil assistenten skal trykke med hånden.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(38,8,'8. Omvendt Løvseths manøver (Modifisert Ruben II: 4.og 5. finger i posteriore aksille av posteriore skulder, tommel presser posteriort på anteriore skulder) utføres korrekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(38,9,'9. Gjentar omvendt Løvsets med gyngende bevegelse på suprapubistrykket.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(38,10,'10. Gjentar Mc Roberts manøver');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(38,11,'11. Bimanuell omvendt Løvsets (Hjelper til med ledige hånd for å gi ytterligere trykk på posteriore del av anteriore skulder) utføres korrekt');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(38,12,'12. Omvendt Wood´s manøver (trykk på anteriore del av anteriore skulder, og posteriore del av posteriore skulder, skrur barnet ut med magen opp) utføres korrekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(38,13,'13. Gir tocolyse med nitroglycerin sublingualt.\n[Hvor ligger nitroglyserinen? Kjøleskap på medisinrommet]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(38,14,'14. Forløser posteriore arm: Lokaliserer korrekt arm og drar armen forsiktig over fosterets bryst og ansikt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(38,15,'15. Fraktur av clavicula, bilateralt hvis nødvendig.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(38,16,'16. Firfotstilling, forsøker å forløse bakre skulder.');

/*next*/
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(39,'TIL OPERATØR: SKULDERDYSTOCI.\n\nHold veldig godt tak i dukken, den roterer lett.\n\nLESES HØYT: SETT 12, KASUSTIKK 5:\nAndregangsføderske med kostholdsregulert svangerskapsdiabetes, til termin. Jordmor har ønsket deg tilstede på stuen i siste del av trykkefasen grunnet patologisk CTG. Etter 45 minutters trykking forløses hodet.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(39,1,'1. Identifiserer skulderdystoci og angir høyt ryggens posisjon til teamet.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(39,2,'2. Aktiverer alarm\n[Hvor er alarmknappen? Inne på fødestuen, på kontrollpanelet på veggen]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(39,3,'3. Optimaliserer pasientens posisjon (kanten av fødeseng, senker ryggen på sengen)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(39,4,'4. Seponerer oxytocin hvis dette pågår.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(39,5,'5. Vurderer episiotomi- er det mulig?');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(39,6,'6. Mc Roberts manøver (skarp fleksjon av hofter mot abdomen) utføres korrekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(39,7,'7. Ber assistent utføre jevnt suprapubistrykk mens man selv forsøker å forløse- viser retningen man vil assistenten skal trykke med hånden.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(39,8,'8. Omvendt Løvseths manøver (Modifisert Ruben II: 4.og 5. finger i posteriore aksille av posteriore skulder, tommel presser posteriort på anteriore skulder) utføres korrekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(39,9,'9. Gjentar omvendt Løvsets med gyngende bevegelse på suprapubistrykket.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(39,10,'10. Gjentar Mc Roberts manøver');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(39,11,'11. Bimanuell omvendt Løvsets (Hjelper til med ledige hånd for å gi ytterligere trykk på posteriore del av anteriore skulder) utføres korrekt');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(39,12,'12. Omvendt Wood´s manøver (trykk på anteriore del av anteriore skulder, og posteriore del av posteriore skulder, skrur barnet ut med magen opp) utføres korrekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(39,13,'13. Gir tocolyse med nitroglycerin sublingualt.\n[Hvor ligger nitroglyserinen? Kjøleskap på medisinrommet]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(39,14,'14. Forløser posteriore arm: Lokaliserer korrekt arm og drar armen forsiktig over fosterets bryst og ansikt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(39,15,'15. Fraktur av clavicula, bilateralt hvis nødvendig.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(39,16,'16. Firfotstilling, forsøker å forløse bakre skulder.');

/*Creating Session*/
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(12,19,0,1);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(12,20,0,2);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(12,21,0,3);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(12,38,1,4);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(12,39,1,5);

INSERT INTO Session(session_id)VALUES(13);

insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (22, 9, 6, 'TIL OPERATØR: FOSTERHODET\nDersom det er første gang de skal kjenne på fosterhodet, forklarer du at du ønsker at de skal oppgi posisjon etter ledende del, venstre/høyre, samt stasjon- for eksempel venstre occiput anterior, lille fontanelle kl 2, 3 under spina (alternativt stasjon +3).\n\nHODET STÅR  i en høyre occiput posterior,  lille fontanelle kl 8, med pilsømmen lett avveket mot høyre, 1 under spina.\nVED ABDOMINAL PALPASJON er det vanskelig å vurdere hodet. Ryggen virker å ligge mot høyre.\n\nLESES HØYT:  Sett 13, kasustikk 1:\nP0, til termin. Spontan start av fødsel, noe langsom fremgang. Det er hengt opp drypp, som nå går på 120. Det er nå full åpning. Jordmor ønsker at du vurderer fosterhodets posisjon før trykkestart.');

/*next*/
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (23, 3, 5, 'TIL OPERATØR: FOSTERHODET\n\nHODET STÅR  i en høyre occiput anterior,  lille fontanelle kl 10, med pilsømmen lett avveket mot høyre, til spina.\n\nVED ABDOMINAL PALPASJON er det vanskelig å vurdere fosterposisjon.\n\nLESES HØYT:  Sett 13, kasustikk 2:\nP0, spontan start av fødsel i uke 41+0.  Grav adipositas. Hun har hatt mye vondt, og fikk epidural på 5 cm. Fikk så en risvekkelse, og det ble hengt opp drypp, som nå går på 90. Det har nå vært full åpning i 45 minutter, og jordmor ønsker at du skal vurdere hvor fosterhodet står. ');

/*next*/
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (24, 1, 6, 'TIL OPERATØR: FOSTERHODET\n\nHODET STÅR  i en venstre occiput anterior,  lille fontanelle kl 1, med pilsømmen lett avveket mot venstre, 1 under spina.\nVED ABDOMINAL PALPASJON kjennes 1/5 av hodet, ryggen i midtlinjen\n\nLESES HØYT:  Sett 13, kasustikk 3:\nP0, spontan start av fødsel til termin.  Hun hadde en lang latensfase, men det har etter dette gått greit fremover. Du tilkalles grunnet patologisk CTG.');

/*next*/
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (25, 27, 3, 'TIL OPERATØR: FOSTERHODET\n\nHODET STÅR  i en høyre panne anterior, frontalben kl 10, 2 over spina\n\nVED ABDOMINAL PALPASJON kjennes 4/5  av hodet, ryggen i midtlinjen\n\nLESES HØYT:  Sett 13, kasustikk 4:\nP1, spontan start av fødsel til termin.  Langsom fremgang, fikk EDA på 6 cm. Har nå et drypp som går på 60. Jordmor er veldig i tvil om hvordan hodet står, og ønsker at du skal gjøre en vurdering. ');

/*next*/
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (26, 2, 8, 'TIL OPERATØR: FOSTERHODET\n\nHODET STÅR  i en venstre occiput anterior,  lille fontanelle kl 2, med pilsømmen avveket mot venstre, 3 under spina.\nVED ABDOMINAL PALPASJON kjennes 0/5 av hodet, ryggen mot venstre.\n\nLESES HØYT:  Sett 13, kasustikk 5:\nP0, spontan start av fødsel til termin.  Det har gått greit fremover til full åpning. Fikk så en risvekkelse, og man hang opp et drypp, som nå går på 90. Hun har nå trykket i 50 minutter. Jordmor ønsker at du skal vurdere hvordan hodet står. ');

/*Creating Session*/
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(13,22,0,1);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(13,23,0,2);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(13,24,0,3);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(13,25,0,4);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(13,26,0,5);

INSERT INTO Session(session_id)VALUES(14);

INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(40,'TIL OPERATØR:  MANUELL ROTASJON\nDersom de ikke har hatt scenario med manuell rotasjon før, forklarer og viser du hvordan det gjøres, og hvilke håndgrep som går an.\n\nHODET STÅR i en VENSTRE OCCIPUT POSTERIOR, lille fontanelle kl 5, 2 under spina.\n\nLESES HØYT: Sett 14, kasustikk 1:\nP0, til termin. Har vært noe langsom fremgang i fødsel. Hun fikk EDA på 7 cm. Dryppet går nå på 120. Du tilkalles av jordmor etter 45 minutters trykking, hun synes det har vært lite fremgang på trykking på tross av gode rier, og mor er nå svært sliten.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(40,1,'1. Vurderer korrekt fosterhodets posisjon og stasjon, lav terskel for ultralyd.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(40,2,'2. Vurderer korrekt indikasjon for manuell rotasjon\n\n[Indikasjon? Full åpning, +2 under spina, påvist feilinnstilling som persisterer i 30 min, eller indikasjon for øyeblikkelig forløsning der den ikke står tangrett. Man kan gjøre manuell rotasjon på panneinstilling fra spina og ned, men dette er for de erfarne]]\n\n[Når skal man ikke forsøke å rotere manuelt?\nHodet over spina. Ikke full åpning- større sjanse for cervixrift. ]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(40,3,'3. Sørger for tom blære');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(40,4,'4.  Bestemmer seg for hvordan de vil rotere basert på posisjon,  hvilket grep de ønsker å bruke, og plasserer hånden korrekt.\n\n[Supinert grep? Tommel på fremre parietalben, plasserer pekefinger og langefinger på det anteriore segment av lambdoidalsuturen, nær lille fontanelle. Ringfinger og lillefinger på bakre parietalben]\n\n[Pronert/skrått grep: Hånd på tvers over mot pronert, tommel på bakre parietalben, fingre på fremre parietalben]\n\n[Når bør man fortrinnsvis velge supinert grep? Ved plan om å umiddelbart legge tang, hånden fungerer som splint til man får tangbransjen på plass. Her vil man alltid legge posteriore blad først (altså erstatte hånden med tang]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(40,5,'5. Skyver opp og begynner å flektere og rotere, klar til ri.\n[Når skal man ikke skyve opp? Hvis den står høyere enn +2]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(40,6,'6. Fortsetter å flektere og rotere fosterhodet korrekt på neste ri.\n\n[Når avslutter du? Dersom det ikke er noen progresjon på to rier. Dersom det er en progresjon, fortsetter man til hodet er rotert]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(40,7,'7. Holder hodet i ny posisjon over et par rier for å sikre at det ikke roterer tilbake til opprinnelig posisjon.');

/*next*/
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(41,'TIL OPERATØR:  MANUELL ROTASJON\n\nHODET STÅR i en HØYRE OCCIPUT POSTERIOR, lille fontanelle kl 8, 2 under spina.\n\nLESES HØYT: Sett 14, kasustikk 2:\nP1, til termin. Du har ikke hørt noe om fødselen før du tilkalles av jordmor. De har da trykket i 30 minutter med dårlig fremgang.  Jordmor lurer på om det foreligger en occiput posterior.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(41,1,'1. Vurderer korrekt fosterhodets posisjon og stasjon, lav terskel for ultralyd.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(41,2,'2. Vurderer korrekt indikasjon for manuell rotasjon\n\n[Indikasjon? Full åpning, +2 under spina, påvist feilinnstilling som persisterer i 30 min, eller indikasjon for øyeblikkelig forløsning der den ikke står tangrett. Man kan gjøre manuell rotasjon på panneinstilling fra spina og ned, men dette er for de erfarne]]\n\n[Når skal man ikke forsøke å rotere manuelt?\nHodet over spina. Ikke full åpning- større sjanse for cervixrift. ]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(41,3,'3. Sørger for tom blære');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(41,4,'4.  Bestemmer seg for hvordan de vil rotere basert på posisjon,  hvilket grep de ønsker å bruke, og plasserer hånden korrekt.\n\n[Supinert grep? Tommel på fremre parietalben, plasserer pekefinger og langefinger på det anteriore segment av lambdoidalsuturen, nær lille fontanelle. Ringfinger og lillefinger på bakre parietalben]\n\n[Pronert/skrått grep: Hånd på tvers over mot pronert, tommel på bakre parietalben, fingre på fremre parietalben]\n\n[Når bør man fortrinnsvis velge supinert grep? Ved plan om å umiddelbart legge tang, hånden fungerer som splint til man får tangbransjen på plass. Her vil man alltid legge posteriore blad først (altså erstatte hånden med tang]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(41,5,'5. Skyver opp og begynner å flektere og rotere, klar til ri.\n[Når skal man ikke skyve opp? Hvis den står høyere enn +2]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(41,6,'6. Fortsetter å flektere og rotere fosterhodet korrekt på neste ri.\n\n[Når avslutter du? Dersom det ikke er noen progresjon på to rier. Dersom det er en progresjon, fortsetter man til hodet er rotert]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(41,7,'7. Holder hodet i ny posisjon over et par rier for å sikre at det ikke roterer tilbake til opprinnelig posisjon.');


/*next*/
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (27, 9, 8, 'TIL OPERATØR: FOSTERHODET\n\nDersom det er første gang de skal kjenne på fosterhodet, forklarer du at du ønsker at de skal oppgi posisjon etter ledende del, venstre/høyre, samt stasjon- for eksempel venstre occiput anterior, lille fontanelle kl 2, 3 under spina (alternativt stasjon +3).\n\nHODET STÅR  i en høyre occiput posterior,  lille fontanelle kl 8, med pilsømmen lett avveket mot høyre, 3 under spina.\nVED ABDOMINAL PALPASJON  kjennes 0/5 av hodet. Ryggen ligger mot høyre.\n\nLESES HØYT:  Sett 14, kasustikk 3:\nP0, til termin. Indusert grunnet hypertensjon. Har vært langsom, men akseptabel fremgang. EDA ble aktivert på 8 cm. Dryppet går nå på 120. Jordmor tilkaller deg når man har trykket i 30 minutter, hun synes det er dårlig fremgang og ønsker at du vurderer fosterhodets posisjon.');

/*next*/
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (28, 50, 4, 'TIL OPERATØR: FOSTERHODET\n\nHODET STÅR  i en bakre asynklitisme, 1 over spina.\nVED ABDOMINAL PALPASJON  kjennes 4/5 av hodet. Ryggen kan ikke vurderes.\n\nLESES HØYT:  Sett 14, kasustikk 4:\nP2, til termin. Grei fremgang til 7 cm, har etter dette gått tregt. Du tilkalles når det er blitt full åpning. Jordmor er veldig i tvil om hvordan fosterhodet står.');

/*next*/
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (29, 4, 8, 'TIL OPERATØR: FOSTERHODET\n\nHODET STÅR  i en høyre occiput anterior, lille fontanelle kl 11, 3 under spina.\nVED ABDOMINAL PALPASJON  kjennes 0/5 av hodet. Ryggen ligger i midtlinjen.\n\nLESES HØYT:  Sett 14, kasustikk 5:\nP0, uke 40+5. Spontan start av fødsel, grei fremgang. Har ikke hatt behov for EDA eller drypp. Du tilkalles når hun har trykket i 1 time. ');

/*Creating Session*/
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(14,40,1,1);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(14,41,1,2);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(14,27,0,3);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(14,28,0,4);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(14,29,0,5);


/*
Updates
*/
UPDATE CaseProcedureOption set otext = 'Bestemmer seg for hvordan de vil rotere basert på posisjon,  hvilket grep de ønsker å bruke, og plasserer hånden korrekt.\n\n[Supinert grep? Tommel på fremre parietalben, plasserer pekefinger og langefinger på det anteriore segment av lambdoidalsuturen, nær lille fontanelle. Ringfinger og lillefinger på bakre parietalben]\n\n[Pronert/skrått grep: Hånd på tvers over mot pronert, tommel på bakre parietalben, fingre på fremre parietalben]\n\n[Når bør man fortrinnsvis velge supinert grep? Ved plan om å umiddelbart legge tang, hånden fungerer som splint til man får tangbransjen på plass. Her vil man alltid legge posteriore blad først (altså erstatte hånden med tang]' WHERE caseprocedure_id = 26 AND option_id = 4;

UPDATE CaseProcedureOption set otext = 'Bestemmer seg for hvordan de vil rotere basert på posisjon,  hvilket grep de ønsker å bruke, og plasserer hånden korrekt.\n\n[Supinert grep? Tommel på fremre parietalben, plasserer pekefinger og langefinger på det anteriore segment av lambdoidalsuturen, nær lille fontanelle. Ringfinger og lillefinger på bakre parietalben]\n\n[Pronert/skrått grep: Hånd på tvers over mot pronert, tommel på bakre parietalben, fingre på fremre parietalben]\n\n[Når bør man fortrinnsvis velge supinert grep? Ved plan om å umiddelbart legge tang, hånden fungerer som splint til man får tangbransjen på plass. Her vil man alltid legge posteriore blad først (altså erstatte hånden med tang]' WHERE caseprocedure_id = 27 AND option_id = 4;

UPDATE CaseProcedureOption set otext = 'Bestemmer seg for hvordan de vil rotere basert på posisjon,  hvilket grep de ønsker å bruke, og plasserer hånden korrekt.\n\n[Supinert grep? Tommel på fremre parietalben, plasserer pekefinger og langefinger på det anteriore segment av lambdoidalsuturen, nær lille fontanelle. Ringfinger og lillefinger på bakre parietalben]\n\n[Pronert/skrått grep: Hånd på tvers over mot pronert, tommel på bakre parietalben, fingre på fremre parietalben]\n\n[Når bør man fortrinnsvis velge supinert grep? Ved plan om å umiddelbart legge tang, hånden fungerer som splint til man får tangbransjen på plass. Her vil man alltid legge posteriore blad først (altså erstatte hånden med tang]' WHERE caseprocedure_id = 28 AND option_id = 4;



/*
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(5,'');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(,,'');
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (11, 0, 0, '');
*/



