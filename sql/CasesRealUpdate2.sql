INSERT INTO Session(session_id)VALUES(5);

insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (6, 8, 7, 'Til operatør: FOSTERHODET.  Dersom det er første gang de skal kjenne på fosterhodet, forklarer du at du ønsker at de skal oppgi posisjon etter ledende del, venstre/høyre, samt stasjon- for eksempel venstre occiput anterior, lille fontanelle kl 2, 3 under spina (alternativt stasjon +3)\n\nHODET STÅR  i en høyre occiput posterior, lille fontanelle kl 7, pilsømmen lett avveket ned mot venstre, 2 under spina.\nHVIS DE PALPERER ABDOMINALT kjennes ⅕ av hodet, vanskelig å kjenne hvor ryggen ligger. \n\nLeses høyt:  Sett 5, kasustikk 1:\nP0, indusert på overtid.  Det har vært langsom fremgang. Oxytocindryppet går på 120. Har epidural, som har halvsidig effekt. Det er nå full åpning. Du tilkalles av jordmor, som ønsker at du kjenner på fosterhodets posisjon før man starter trykking.');
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (7, 25, 7, 'Til operatør: FOSTERHODET.\n\nHODET STÅR  i en  venstre panne anterior, pannen og store fontanelle kl 1, pilsømmen i likevidden.\nHVIS DE PALPERER ABDOMINALT kjennes 1/5 av hodet, ryggen i midtlinjen.\n\nFORKLAR  DEM ETTER PALPASJONEN hvordan panneinnstillingens posisjon gjør at man har den mento-parietale diameteren som passerer (fra haken til toppen av parietalbenene), som er betydelig mye større enn den gunstige bakhodediameteren. Det er derfor nærmest umulig for hodet å passere spina i en panneinnstilling. Hodet må enten deflektere ytterligere mot et ansikt eller flektere via en sinciput mot et bakhode for å komme forbi. Denne panneinnstillingen må altså ha passert som bakhode eller som ansikt, og deretter deflektert/flektert.\n\nLESES HØYT:  Sett 5, kasustikk 2:\nP2, til termin. Spontan start av fødsel.  Du ringes av jordmor, som forteller at det har gått svært raskt fremover, hun åpnet seg fra 4 cm til full åpning og hodet under spina mellom to vaginale eksplorasjoner. Jordmor føler imidlertid at det nå har stoppet litt opp, på tross av gode rier. Hun mener hodet står på bekkenbunnen, men er usikker på posisjonen, og ønsker at du kommer for å kjenne før man starter trykking.');
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (8, 1, 7, 'Til operatør: FOSTERHODET.\n\nHODET STÅR  i en  venstre occiput anterior, lille fontanelle kl 1, pilsømmen lett avveket ned mot venstre.\nHVIS DE PALPERER ABDOMINALT kjennes 1/5 av hodet, ryggen i midtlinjen.\n\nLESES HØYT:  Sett 5, kasustikk 3:\nP0, indusert på overtid. Det har vært noe treg fremgang i fødselen, og hun har hatt mye vondt. EDA på 6 cm, stoppet litt opp etter dette. Det har nå vært full åpning i 1 time. Jordmor ringer fordi hodet står på bekkenbunn, og hun ønsker å starte trykking, men hun er usikker på posisjonen av fosterhodet.');
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (9, 49, 5, 'Til operatør: FOSTERHODET.
\nHODET STÅR  i en fremre asynklitisme, med pilsømmen som et smilefjes baktil, rygg mot høyre, til spina.\nHVIS de palperer abdominalt, kjennes 3/5 av hodet, rygg mot høyre.\nHOLD HODET MED BEGGE HENDENE ETTER AT DU HAR PLASSERT DET, DET GLIR VELDIG LETT UT AV POSISJON.\n\nFORKLAR etter palpasjonen at en god huskeregel er at på fremre asynklitisme (anteriore parietalben presenterer) kjennes pilsømmen langt baktil, som et smilefjes, forenelig med “happy ending” og vaginal fødsel. En bakre asynklitisme (posteriore parietalben presenterer) kjennes som et surt smilefjes foran, og er ikke forenelig med vaginal fødsel. La dem også kjenne hvor godt det her kjennes at hodet ikke er engasjert i bekkenet, selv om det står til spina.\n\nLESES HØYT:  Sett 5, kasustikk 4:\nP1, spontan start av fødselen. Rask fremgang til 7 cm, har deretter gått langsomt. Det er nå 9 cm, med en kant igjen. Jordmor ringer fordi lite har skjedd de siste 3 timene, på tross av gode rier. Hodet står under spina, men hun synes ikke det står helt sluttrotert, og vil gjerne at du kommer og kjenner.');
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (10, 6, 5, 'Til operatør: FOSTERHODET.\nHODET STÅR  i en venstre occiput posterior, lille fontanelle kl 4.\nHVIS de palperer abdominalt, kjennes 2/5 av hodet, rygg mot venstre.\n\nFORKLAR hvorfor en OP innstilling så tidlig ikke har noen betydning (denne står jo dessuten nesten i en tverr). Rotasjon av fosterhodet kan skje helt fram til de siste par riene før hodet står på bekkenbunn. Man har funnet ut at de fleste som starter som OP tidlig i fødsel, snur seg til OA i løpet av forløpet. Man fant også at en betydelig andel av de som fødes i en OP, startet fødselen i en OA.\n\nLESES HØYT:  Sett 5, kasustikk 5:\nP0, uke 41+6. Hadde time til induksjon, men kom inn i spontan fødsel. Mor har hatt vonde rier, og fikk tidlig EDA, som har god effekt.  Du har fulgt partogrammet sporadisk, og sett at det har vært langsom, men tilfredstillende fremgang. Du ringes så av jordmor, som nettopp har overtatt pasienten. Hun hadde fått rapportert at hodet sto 2 under spina, og det snart ville være klart til å trykke, men hun er usikker på funnene sine, og ønsker at du skal komme og kjenne.');

/*Creating Session*/
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(5,6,0,1);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(5,7,0,2);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(5,8,0,3);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(5,9,0,4);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(5,10,0,5);


INSERT INTO Session(session_id)VALUES(6);

INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(16,'TIL OPERATØR:  SETELEIE. Dersom det er første gang de kjører seteleie-scenarioet, forklar dem at scenarioet starter med at man gradvis går igjennom progresjonen i fødselen, og deretter forløser, som vanlig.\nNÅR HODET forløses, skal det holdes litt SKRÅTT, slik at de må korrigere manuelt før Mariceu-Smellie-Veit.\nHUSK Å HOLDE HODET IGJEN ETTER LØVSETS, slik at de må la det henge litt før nakkeknuten blir synlig.\n\nLESES HØYT: SETT 6, KASUSTIKK 1\nP0, uke 41+0. Kjent seteleie, spontan start av fødsel. Barnet er estimert til 3750 gram. Det er fin fosterlyd.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(16,1	,'1. Vurderer korrekt progresjon av fødselen.\n[SPØR: Hvilke kriterier bør man følge for vaginale setefødsler?\nFrem til 6 cm: Regler som ved hodeleie. Krysses tiltakslinjen (4 t): Oxytocin til gode rier.\nEtter 6 cm: 1cm/time.  Setet bør ideelt stå til eller like over spina på 6 cm.  Krysses tiltakslinjen (4t), er tiltaket da sectio.\n\nHOLD SETET HØYT: Hva gjør du på et protrahert forløp eller setet høyt etter 6 cm? Amniotomi etter vanlige kriterier, i sectioberedskap. Oxytocin ved dårlige rier. Vurdere på nytt etter 1 time. Dersom ingen fremgang- sectio]\n\nFØR SETET TIL SPINA: Protrahert forløp? Kontrollert amniotomi etter vanlige kriterer i sectioberedskap. Oxytocin ved dårlige rier, vurdere etter 1 time med gode rier. Dersom ingen fremgang: Sectio]\n\nFØR SETET TIL UNDER SPINA: Protrahert forløp uten full åpning? Kontrollert amniotomi i sectioberedskap. Oxytocin ved dårlige rier.  Ingen fremgang- sectio.\nVed full åpning: Prøvetrykking over 3 gode rier, hvis ingen fremgang- Sectio.\n\nFØR TIL SLUTT SETET PÅ BEKKENBUNNEN OG START DEN PRAKTISKE DELEN]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(16,2,'2. Sørger for tom blære.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(16,3,'3. “Hands off” utover vanlig palpasjon, frem til setet står i utskjæringen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(16,4,'4. Vurderer en episiotomi når setet står i utskjæringen.\n[DERSOM DE VURDERER EPISIOTOMI, SPØR: Hva gjør du hvis setet står i utskjæringen, det er lagt episiotomi, og en fot åpenbart bremser progresjonen i perineum? Løsner på foten]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(16,5,'5. Sørger for at barnet roterer ut med ryggen anteriort.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(16,6,'6. Når barnet er født til umbilicus fatter man om barnets hofter med et klede med korrekt plassering av hendene.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(16,7,'7. Drar ned til scapula/en aksille er synlig.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(16,8,'8. Utfører Løvsets manøver korrekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(16,9,'9.  Lar barnet henge i 30 sekunder eller til nakkeknuten er synlig.\n[SPØR: Hvis ikke synlig etter 30 sek? Tang på sistkomne hode]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(16,10,'10. Palperer posisjon og stasjon av hodet, korrigerer hvis skrått');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(16,11,'11. Ber assistent støtte perineum.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(16,12,'12.  Utfører korrekt Mariceu-Smellie-Veits (MSV) manøver når nakkeknuten er synlig (høyre hånd finner maxillen og appliserer lett trykk, mens venstre hånd er plassert med pekefinger og langfinger på nakkeknuten for å unngå overdreven ekstensjon i nakken)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(16,13,'13. Ber assistent om symfysetrykk hvis barnet ikke kommer lett med MSV-manøver.');

/*next*/
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(17,'TIL OPERATØR:  SETELEIE.\nNÅR HODET forløses, skal det holdes litt RETT.\nHUSK Å HOLDE IGJEN HODET LITT ETTER LØVSETS MANØVER, slik at de må la barnet henge litt før nakkeknuten blir synlig.\n\nLESES HØYT: SETT 6, KASUSTIKK 2\nP1, tidligere født i sete. Hun er til termin, spontan start av fødsel.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(17,1,'1. Vurderer korrekt progresjon av fødselen.\n\n[SPØR: Hvilke kriterier bør man følge for vaginale setefødsler?\nFrem til 6 cm: Regler som ved hodeleie. Krysses tiltakslinjen (4 t): Oxytocin til gode rier.\nEtter 6 cm: 1cm/time.  Setet bør ideelt stå til eller like over spina på 6 cm.  Krysses tiltakslinjen (4t), er tiltaket da sectio.\n\nHOLD SETET HØYT: Hva gjør du på et protrahert forløp eller setet høyt etter 6 cm? Amniotomi etter vanlige kriterier, i sectioberedskap. Oxytocin ved dårlige rier. Vurdere på nytt etter 1 time. Dersom ingen fremgang- sectio]\n\nFØR SETET TIL SPINA: Protrahert forløp? Kontrollert amniotomi etter vanlige kriterer i sectioberedskap. Oxytocin ved dårlige rier, vurdere etter 1 time med gode rier. Dersom ingen fremgang: Sectio]\n\nFØR SETET TIL UNDER SPINA: Protrahert forløp uten full åpning? Kontrollert amniotomi i sectioberedskap. Oxytocin ved dårlige rier.  Ingen fremgang- sectio.Ved full åpning: Prøvetrykking over 3 gode rier, hvis ingen fremgang- Sectio.\n\nFØR TIL SLUTT SETET PÅ BEKKENBUNNEN OG START DEN PRAKTISKE DELEN]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(17,2,'2. Sørger for tom blære.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(17,3,'3. “Hands off” utover vanlig palpasjon, frem til setet står i utskjæringen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(17,4,'4. Vurderer en episiotomi når setet står i utskjæringen.\n[DERSOM DE VURDERER EPISIOTOMI, SPØR: Hva gjør du hvis setet står i utskjæringen, det er lagt episiotomi, og en fot åpenbart bremser progresjonen i perineum? Løsner på foten]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(17,5,'5. Sørger for at barnet roterer ut med ryggen anteriort.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(17,6,'6. Når barnet er født til umbilicus fatter man om barnets hofter med et klede med korrekt plassering av hendene.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(17,7,'7. Drar ned til scapula/en aksille er synlig.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(17,8,'8. Utfører Løvsets manøver korrekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(17,9,'9.  Lar barnet henge i 30 sekunder eller til nakkeknuten er synlig.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(17,10,'10. Palperer posisjon og stasjon av hodet, korrigerer hvis skrått');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(17,11,'11. Ber assistent støtte perineum.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(17,12,'12.  Utfører korrekt Mariceu-Smellie-Veits (MSV) manøver når nakkeknuten er synlig (høyre hånd finner maxillen og appliserer lett trykk, mens venstre hånd er plassert med pekefinger og langfinger på nakkeknuten for å unngå overdreven ekstensjon i nakken)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(17,13,'13. Ber assistent om symfysetrykk hvis barnet ikke kommer lett med MSV-manøver.');

/*next*/
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(18,'TIL OPERATØR: PUDENDAL\nDersom det er første gang de har pudendal-scenarioet, spør om de har satt pudendal før. Hvis ikke, vis dem Kobak-nålen og forklar hva de skal gjøre.\n\nHODET STÅR til spina.\n\nLESES HØYT:  SETT 6, KASUSTIKK 3.\nP1, til termin, spontan start av fødselen. Hun ønsket seg egentlig EDA, men det har gått for raskt fremover. Jordmor ringer og lurer på om du kan sette en pudendal.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(18,1,'1. Spør etter kontraindikasjoner (følsomhet for lokalanestesi, koagulasjonsforstyrrelser)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(18,2,'2. Identifiser spina ischiadica');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(18,3,'3. Ber om riktig legemiddel (Xylocain 1%/Marcain 0,25%)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(18,4,'4. Korrekt håndtering av Kobaks nål.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(18,5,'5. Plasserer pekefinger på spina, og fører enden av introduseren mellom pekefinger og langfinger til enden treffer like nedenfor spina og fører inn nålen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(18,6,'6. Aspirerer og setter inn 2 ml av løsningen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(18,7,'7.  Flytter nålen i en vifteformet bevegelse 4 ganger uten å trekke den ut, aspirerer og setter 2 ml på hvert sted, totalt 10 ml på hver side. Alternativt føres nålen dypere inn til man har gått igjennom lig.sacrospinosus, og resten av medikamentet deponeres i en enkelt bolus der.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(18,8,'8. Trekker nålen tilbake i introduseren før man trekker introduseren ut av vagina. ');

/*next*/
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(19,'TIL OPERATØR: PUDENDAL\nHODET står 1 under spina.\n\nLESES HØYT:  SETT 6, KASUSTIKK 4.\nP0 til termin. Spontan start av fødsel. Har fødselsangst, og fikk tidlig EDA. Har kun hatt halvsidig effekt, og har fortsatt vondt. Mor er stresset. Jordmor ringer og lurer på om du kan sette en pudendal.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(19,1,'1. Spør etter kontraindikasjoner (følsomhet for lokalanestesi, koagulasjonsforstyrrelser)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(19,2,'2. Identifiser spina ischiadica');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(19,3,'3. Ber om riktig legemiddel (Xylocain 1%/Marcain 0,25%)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(19,4,'4. Korrekt håndtering av Kobaks nål.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(19,5,'5. Plasserer pekefinger på spina, og fører enden av introduseren mellom pekefinger og langfinger til enden treffer like nedenfor spina og fører inn nålen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(19,6,'6. Aspirerer og setter inn 2 ml av løsningen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(19,7,'7. Flytter nålen i en vifteformet bevegelse 4 ganger uten å trekke den ut, aspirerer og setter 2 ml på hvert sted, totalt 10 ml på hver side. Alternativt føres nålen dypere inn til man har gått igjennom lig.sacrospinosus, og resten av medikamentet deponeres i en enkelt bolus der.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(19,8,'8. Trekker nålen tilbake i introduseren før man trekker introduseren ut av vagina. ');

/*next*/
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(20,'TIL OPERATØR: PUDENDAL\nHODET står 1 under spina.\n\n\nLESES HØYT:  SETT 6, KASUSTIKK 5.\nP0, indusert på indikasjon intrauterin veksthemming. Har gått greit fremover, fikk EDA på 7 cm, som initalt virket bra, men hun har nå mye vondt baktil. Jordmor ønsker at du skal forsøke å sette en pudendal.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(20,1,'1. Spør etter kontraindikasjoner (følsomhet for lokalanestesi, koagulasjonsforstyrrelser)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(20,2,'2. Identifiser spina ischiadica
');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(20,3,'3. Ber om riktig legemiddel (Xylocain 1%/Marcain 0,25%)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(20,4,'4. Korrekt håndtering av Kobaks nål.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(20,5,'5. Plasserer pekefinger på spina, og fører enden av introduseren mellom pekefinger og langfinger til enden treffer like nedenfor spina og fører inn nålen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(20,6,'6. Aspirerer og setter inn 2 ml av løsningen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(20,7,'7. Flytter nålen i en vifteformet bevegelse 4 ganger uten å trekke den ut, aspirerer og setter 2 ml på hvert sted, totalt 10 ml på hver side. Alternativt føres nålen dypere inn til man har gått igjennom lig.sacrospinosus, og resten av medikamentet deponeres i en enkelt bolus der.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(20,8,'8. Trekker nålen tilbake i introduseren før man trekker introduseren ut av vagina. ');

/*Creating Session*/
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(6,16,1,1);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(6,17,1,2);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(6,18,1,3);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(6,19,1,4);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(6,20,1,5);

INSERT INTO Session(session_id)VALUES(7);

/*next*/
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(21,'TIL OPERATØR:  SETELEIE. Dersom det er første gang de kjører seteleie-scenarioet, forklar dem at scenarioet starter med at man gradvis går igjennom progresjonen i fødselen, og deretter forløser, som vanlig.\nNÅR HODET forløses, skal det holdes litt SKRÅTT, slik at de må korrigere manuelt før Mariceu-Smellie-Veit.\nHUSK Å HOLDE HODET IGJEN ETTER LØVSETS, slik at de må la det henge litt før nakkeknuten blir synlig.\n\nLESES HØYT: SETT 7, KASUSTIKK 1\nP0, til termin. Spontan start av fødsel. Kjent seteleie, barnet er estimert til 3500 gram.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(21,1,'1. Vurderer korrekt progresjon av fødselen.\n[SPØR: Hvilke kriterier bør man følge for vaginale setefødsler?\nFrem til 6 cm: Regler som ved hodeleie. Krysses tiltakslinjen (4 t): Oxytocin til gode rier.\nEtter 6 cm: 1cm/time.  Setet bør ideelt stå til eller like over spina på 6 cm.  Krysses tiltakslinjen (4t), er tiltaket da sectio.\n\nHOLD SETET HØYT: Hva gjør du på et protrahert forløp eller setet høyt etter 6 cm? Amniotomi etter vanlige kriterier, i sectioberedskap. Oxytocin ved dårlige rier. Vurdere på nytt etter 1 time. Dersom ingen fremgang- sectio\n\nFØR SETET TIL SPINA: Protrahert forløp? Kontrollert amniotomi etter vanlige kriterer i sectioberedskap. Oxytocin ved dårlige rier, vurdere etter 1 time med gode rier. Dersom ingen fremgang: Sectio\n\nFØR SETET TIL UNDER SPINA: Protrahert forløp uten full åpning? Kontrollert amniotomi i sectioberedskap. Oxytocin ved dårlige rier.  Ingen fremgang- sectio.\nVed full åpning: Prøvetrykking over 3 gode rier, hvis ingen fremgang- Sectio.\n\nFØR TIL SLUTT SETET PÅ BEKKENBUNNEN OG START DEN PRAKTISKE DELEN]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(21,2,'2. Sørger for tom blære.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(21,3,'3. “Hands off” utover vanlig palpasjon, frem til setet står i utskjæringen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(21,4,'4. Vurderer en episiotomi når setet står i utskjæringen.\n[DERSOM DE VURDERER EPISIOTOMI, SPØR: Hva gjør du hvis setet står i utskjæringen, det er lagt episiotomi, og en fot åpenbart bremser progresjonen i perineum? Løsner på foten]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(21,5,'5. Sørger for at barnet roterer ut med ryggen anteriort.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(21,6,'6. Når barnet er født til umbilicus fatter man om barnets hofter med et klede med korrekt plassering av hendene.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(21,7,'7. Drar ned til scapula/en aksille er synlig.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(21,8,'8. Utfører Løvsets manøver korrekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(21,9,'9.  Lar barnet henge i 30 sekunder eller til nakkeknuten er synlig.\n[SPØR: Hvis ikke synlig etter 30 sek? Tang på sistkomne hode]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(21,10,'10. Palperer posisjon og stasjon av hodet, korrigerer hvis skrått');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(21,11,'11. Ber assistent støtte perineum.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(21,12,'12. Utfører korrekt Mariceu-Smellie-Veits (MSV) manøver når nakkeknuten er synlig (høyre hånd finner maxillen og appliserer lett trykk, mens venstre hånd er plassert med pekefinger og langfinger på nakkeknuten for å unngå overdreven ekstensjon i nakken)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(21,13,'13. Ber assistent om symfysetrykk hvis barnet ikke kommer lett med MSV-manøver.');

/*next*/
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(22,'TIL OPERATØR:  SETELEIE.\nNÅR HODET forløses, skal det holdes litt RETT.\nHUSK Å HOLDE HODET IGJEN ETTER LØVSETS, slik at de må la det henge litt før nakkeknuten blir synlig.\n\nLESES HØYT: SETT 7, KASUSTIKK 2\nP2, uke 41. Kjent seteleie. Fordi hun bor langt unna sykehus, ble det forsøkt ytre vending i uke 38, men barnet snudde seg tilbake. Mor ønsket ikke å forsøke ytre vending igjen, og har bodd på Neptun de siste par ukene. Barnet er estimert til 4200 gram.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(22,1,'1. Vurderer korrekt progresjon av fødselen.\n[SPØR: Hvilke kriterier bør man følge for vaginale setefødsler?\nFrem til 6 cm: Regler som ved hodeleie. Krysses tiltakslinjen (4 t): Oxytocin til gode rier.\nEtter 6 cm: 1cm/time.  Setet bør ideelt stå til eller like over spina på 6 cm.  Krysses tiltakslinjen (4t), er tiltaket da sectio.\n\nHOLD SETET HØYT: Hva gjør du på et protrahert forløp eller setet høyt etter 6 cm? Amniotomi etter vanlige kriterier, i sectioberedskap. Oxytocin ved dårlige rier. Vurdere på nytt etter 1 time. Dersom ingen fremgang- sectio\n\nFØR SETET TIL SPINA: Protrahert forløp? Kontrollert amniotomi etter vanlige kriterer i sectioberedskap. Oxytocin ved dårlige rier, vurdere etter 1 time med gode rier. Dersom ingen fremgang: Sectio\n\nFØR SETET TIL UNDER SPINA: Protrahert forløp uten full åpning? Kontrollert amniotomi i sectioberedskap. Oxytocin ved dårlige rier.  Ingen fremgang- sectio. Ved full åpning: Prøvetrykking over 3 gode rier, hvis ingen fremgang- Sectio.\n\nFØR TIL SLUTT SETET PÅ BEKKENBUNNEN OG START DEN PRAKTISKE DELEN]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(22,2,'2. Sørger for tom blære.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(22,3,'3. “Hands off” utover vanlig palpasjon, frem til setet står i utskjæringen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(22,4,'4. Vurderer en episiotomi når setet står i utskjæringen.
\n[DERSOM DE VURDERER EPISIOTOMI, SPØR: Hva gjør du hvis setet står i utskjæringen, det er lagt episiotomi, og en fot åpenbart bremser progresjonen i perineum? Løsner på foten]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(22,5,'5. Sørger for at barnet roterer ut med ryggen anteriort.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(22,6,'6. Når barnet er født til umbilicus fatter man om barnets hofter med et klede med korrekt plassering av hendene.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(22,7,'7. Drar ned til scapula/en aksille er synlig.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(22,8,'8. Utfører Løvsets manøver korrekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(22,9,'9.  Lar barnet henge i 30 sekunder eller til nakkeknuten er synlig.
\n[SPØR: Hvis ikke synlig etter 30 sek? Tang på sistkomne hode]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(22,10,'10. Palperer posisjon og stasjon av hodet, korrigerer hvis skrått');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(22,11,'11. Ber assistent støtte perineum.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(22,12,'12.  Utfører korrekt Mariceu-Smellie-Veits (MSV) manøver når nakkeknuten er synlig (høyre hånd finner maxillen og appliserer lett trykk, mens venstre hånd er plassert med pekefinger og langfinger på nakkeknuten for å unngå overdreven ekstensjon i nakken)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(22,13,'13. Ber assistent om symfysetrykk hvis barnet ikke kommer lett med MSV-manøver.');

/*next*/
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(23,'TIL OPERATØR:  SETELEIE.\nNÅR HODET forløses, skal det holdes RETT.\nHUSK Å HOLDE HODET IGJEN ETTER LØVSETS, slik at de må la det henge litt før nakkeknuten blir synlig.\n\nLESES HØYT: SETT 7, KASUSTIKK 3:\nP0, uke 40+6. Kjent seteleie, spontan start av fødsel. Barnet er estimert til 3700 gram. \nDet er fin fosterlyd.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(23,1,'1. Vurderer korrekt progresjon av fødselen.\n[SPØR: Hvilke kriterier bør man følge for vaginale setefødsler?\nFrem til 6 cm: Regler som ved hodeleie. Krysses tiltakslinjen (4 t): Oxytocin til gode rier.\nEtter 6 cm: 1cm/time.  Setet bør ideelt stå til eller like over spina på 6 cm.  Krysses tiltakslinjen (4t), er tiltaket da sectio.\n\nHOLD SETET HØYT: Hva gjør du på et protrahert forløp eller setet høyt etter 6 cm? Amniotomi etter vanlige kriterier, i sectioberedskap. Oxytocin ved dårlige rier. Vurdere på nytt etter 1 time. Dersom ingen fremgang- sectio\n\nFØR SETET TIL SPINA: Protrahert forløp? Kontrollert amniotomi etter vanlige kriterer i sectioberedskap. Oxytocin ved dårlige rier, vurdere etter 1 time med gode rier. Dersom ingen fremgang: Sectio\n\nFØR SETET TIL UNDER SPINA: Protrahert forløp uten full åpning? Kontrollert amniotomi i sectioberedskap. Oxytocin ved dårlige rier.  Ingen fremgang- sectio.\nVed full åpning: Prøvetrykking over 3 gode rier, hvis ingen fremgang- Sectio.\n\nFØR TIL SLUTT SETET PÅ BEKKENBUNNEN OG START DEN PRAKTISKE DELEN]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(23,2,'2. Sørger for tom blære.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(23,3,'3. “Hands off” utover vanlig palpasjon, frem til setet står i utskjæringen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(23,4,'4. Vurderer en episiotomi når setet står i utskjæringen.\n[DERSOM DE VURDERER EPISIOTOMI, SPØR: Hva gjør du hvis setet står i utskjæringen, det er lagt episiotomi, og en fot åpenbart bremser progresjonen i perineum? Løsner på foten]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(23,5,'5. Sørger for at barnet roterer ut med ryggen anteriort.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(23,6,'6. Når barnet er født til umbilicus fatter man om barnets hofter med et klede med korrekt plassering av hendene.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(23,7,'7. Drar ned til scapula/en aksille er synlig.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(23,8,'8. Utfører Løvsets manøver korrekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(23,9,'9.  Lar barnet henge i 30 sekunder eller til nakkeknuten er synlig.\n[SPØR: Hvis ikke synlig etter 30 sek? Tang på sistkomne hode]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(23,10,'10. Palperer posisjon og stasjon av hodet, korrigerer hvis skrått');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(23,11,'11. Ber assistent støtte perineum.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(23,12,'12.  Utfører korrekt Mariceu-Smellie-Veits (MSV) manøver når nakkeknuten er synlig (høyre hånd finner maxillen og appliserer lett trykk, mens venstre hånd er plassert med pekefinger og langfinger på nakkeknuten for å unngå overdreven ekstensjon i nakken)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(23,13,'13. Ber assistent om symfysetrykk hvis barnet ikke kommer lett med MSV-manøver.');

/*next*/
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(24,'TIL OPERATØR:  PUDENDAL.\n\nDersom det er første gang de har pudendal-scenarioet, spør om de har satt pudendal før. \nHvis ikke, vis dem Kobak-nålen og forklar hva de skal gjøre.\n\nHODET STÅR til spina.\n\n\nLESES HØYT:  SETT 7, KASUSTIKK 4.\nP0, til termin, spontan start av fødselen. Hun ønsket seg egentlig EDA, men anestesi sto opptatt, og nå er det full åpning.  Jordmor ringer og lurer på om du kan sette en pudendal.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(24,1,'1. Spør etter kontraindikasjoner (følsomhet for lokalanestesi, koagulasjonsforstyrrelser)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(24,2,'2. Identifiser spina ischiadica');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(24,3,'3. Ber om riktig legemiddel (Xylocain 1%/Marcain 0,25%)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(24,4,'4. Korrekt håndtering av Kobaks nål.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(24,5,'5. Plasserer pekefinger på spina, og fører enden av introduseren mellom pekefinger og langfinger til enden treffer like nedenfor spina og fører inn nålen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(24,6,'6. Aspirerer og setter inn 2 ml av løsningen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(24,7,'7.  Flytter nålen i en vifteformet bevegelse 4 ganger uten å trekke den ut, aspirerer og setter 2 ml på hvert sted, totalt 10 ml på hver side. Alternativt føres nålen dypere inn til man har gått igjennom lig.sacrospinosus, og resten av medikamentet deponeres i en enkelt bolus der.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(24,8,'8. Trekker nålen tilbake i introduseren før man trekker introduseren ut av vagina. ');

/*next*/
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(25,'TIL OPERATØR:  PUDENDAL.\nHODET STÅR 2 under spina.\n\nLESES HØYT:  SETT 7, KASUSTIKK 5.\nP2, til termin, spontan start av fødselen. Rask fremgang, og hun har mye vondt. Jordmor ringer og lurer på om du kan sette en pudendal.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(25,1,'1. Spør etter kontraindikasjoner (følsomhet for lokalanestesi, koagulasjonsforstyrrelser)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(25,2,'2. Identifiser spina ischiadica');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(25,3,'3. Ber om riktig legemiddel (Xylocain 1%/Marcain 0,25%)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(25,4,'4. Korrekt håndtering av Kobaks nål.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(25,5,'5. Plasserer pekefinger på spina, og fører enden av introduseren mellom pekefinger og langfinger til enden treffer like nedenfor spina og fører inn nålen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(25,6,'6. Aspirerer og setter inn 2 ml av løsningen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(25,7,'7.  Flytter nålen i en vifteformet bevegelse 4 ganger uten å trekke den ut, aspirerer og setter 2 ml på hvert sted, totalt 10 ml på hver side. Alternativt føres nålen dypere inn til man har gått igjennom lig.sacrospinosus, og resten av medikamentet deponeres i en enkelt bolus der.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(25,8,'8. Trekker nålen tilbake i introduseren før man trekker introduseren ut av vagina. ');

/*Creating Session*/
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(7,21,1,1);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(7,22,1,2);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(7,23,1,3);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(7,24,1,4);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(7,25,1,5);

INSERT INTO Session(session_id)VALUES(8);

INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(26,'TIL OPERATØR:  MANUELL ROTASJON\nDersom de ikke har hatt scenario med manuell rotasjon før, forklarer og viser du hvordan det gjøres, og hvilke håndgrep som går an.\n\nHODET STÅR i en VENSTRE OCCIPUT ANTERIOR, lille fontanelle kl 2, pilsømmen avveket ned mot venstre, 2 under spina.\n\nLESES HØYT: Sett 8, kasustikk 1:\nP0, til termin. Estimert et stort barn på 4100 gram.  Hun fikk EDA på 6 cm, og det har etter dette gått noe tregt. Hun har et drypp som går på 90. Du tilkalles av jordmor når det har vært full åpning i 1 time.  CTG er avvikende. Jordmor synes lite har skjedd siste timen, og hun ønsker at du skal vurdere hodets posisjon.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(26,1,'1. Vurderer korrekt fosterhodets posisjon og stasjon, lav terskel for ultralyd.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(26,2,'2. Vurderer korrekt indikasjon for manuell rotasjon\n\n[Indikasjon? Full åpning, +2 under spina, påvist feilinnstilling som persisterer i 30 min, eller indikasjon for øyeblikkelig forløsning der den ikke står tangrett. Man kan gjøre manuell rotasjon på panneinstilling fra spina og ned, men dette er for de erfarne]\n\n[Når skal man ikke forsøke å rotere manuelt?\nHodet over spina. Ikke full åpning- større sjanse for cervixrift. ]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(26,3,'3. Sørger for tom blære');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(26,4,'4.  Velger enten supinert eller pronert 5-fingers grep med riktig hånd (høyre for lille fontanelle til venstre)  og plasserer hånden korrekt.\n\n[Supinert grep? Tommel på fremre parietalben, plasserer pekefinger og langefinger på det anteriore segment av lambdoidalsuturen, nær lille fontanelle. Ringfinger og lillefinger på bakre parietalben]\n\n[Pronert/skrått grep: Hånd på tvers over mot pronert, tommel på bakre parietalben, fingre på fremre parietalben]\n\n[Når bør man fortrinnsvis velge supinert grep? Ved plan om å umiddelbart legge tang, hånden fungerer som splint til man får tangbransjen på plass. Her vil man alltid legge posteriore blad først (altså erstatte hånden med tang]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(26,5,'5. Skyver opp og begynner å flektere og rotere med pronasjonsbevegelse, klar til ri.\n\n[Når skal man ikke skyve opp? Hvis den står høyere enn +2]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(26,6,'6. Fortsetter å flektere og rotere fosterhodet korrekt på neste ri.\n\n[HOLD IGJEN FOR ROTASJONEN OG SPØR: Når avslutter du? Dersom det ikke er noen progresjon på to rier. Dersom det er en progresjon, fortsetter man til hodet er rotert]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(26,7,'7. Holder hodet i ny posisjon over et par rier for å sikre at det ikke roterer tilbake til opprinnelig posisjon.');

/*next*/
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(27,'TIL OPERATØR:  MANUELL ROTASJON\n\nHODET STÅR i en VENSTRE OCCIPUT POSTERIOR, lille fontanelle kl 4, pilsømmen avveket ned mot høyre, 2 under spina.\n\nLESES HØYT: Sett 8, kasustikk 2:\nP1, uke 41+2.  Det har gått noe tregt fremover. Det ble hengt opp et drypp, men grunnet forverring av CTG ved stimulering, går det kun på 30. Du tilkalles av jordmor når hodet står på bekkenbunn.  CTG er nå avvikende. Jordmor synes det har gått tregt, og lurer på hvordan hodet står innstilt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(27,1,'1. Vurderer korrekt fosterhodets posisjon og stasjon, lav terskel for ultralyd.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(27,2,'2. Vurderer korrekt indikasjon for manuell rotasjon\n\n[Indikasjon? Full åpning, +2 under spina, påvist feilinnstilling som persisterer i 30 min, eller indikasjon for øyeblikkelig forløsning der den ikke står tangrett. Man kan gjøre manuell rotasjon på panneinstilling fra spina og ned, men dette er for de erfarne]]\n\n[Når skal man ikke forsøke å rotere manuelt?Hodet over spina. Ikke full åpning- større sjanse for cervixrift. ]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(27,3,'3. Sørger for tom blære');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(27,4,'4.  Velger enten supinert eller pronert 5-fingers grep med riktig hånd (høyre for lille fontanelle til venstre)  og plasserer hånden korrekt.\n\n[Supinert grep? Tommel på fremre parietalben, plasserer pekefinger og langefinger på det anteriore segment av lambdoidalsuturen, nær lille fontanelle. Ringfinger og lillefinger på bakre parietalben]\n\n[Pronert/skrått grep: Hånd på tvers over mot pronert, tommel på bakre parietalben, fingre på fremre parietalben]\n\n[Når bør man fortrinnsvis velge supinert grep? Ved plan om å umiddelbart legge tang, hånden fungerer som splint til man får tangbransjen på plass. Her vil man alltid legge posteriore blad først (altså erstatte hånden med tang]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(27,5,'5. Skyver opp og begynner å flektere og rotere med pronasjonsbevegelse, klar til ri.\n[Når skal man ikke skyve opp? Hvis den står høyere enn +2]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(27,6,'6. Fortsetter å flektere og rotere fosterhodet korrekt på neste ri.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(27,7,'7. Holder hodet i ny posisjon over et par rier for å sikre at det ikke roterer tilbake til opprinnelig posisjon.');

/*next*/
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(28,'TIL OPERATØR:  MANUELL ROTASJON\n\nHODET STÅR i en VENSTRE OCCIPUT POSTERIOR, lille fontanelle kl 4, pilsømmen avveket ned mot høyre, 2 under spina.\n\nLESES HØYT: Sett 8, kasustikk 3:\nP1, uke 41+2.  Det har gått noe tregt fremover. Det ble hengt opp et drypp, men grunnet forverring av CTG ved stimulering, går det kun på 30. Du tilkalles av jordmor når hodet står på bekkenbunn.  CTG er nå avvikende. Jordmor synes det har gått tregt, og lurer på hvordan hodet står innstilt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(28,1,'1. Vurderer korrekt fosterhodets posisjon og stasjon, lav terskel for ultralyd.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(28,2,'2. Vurderer korrekt indikasjon for manuell rotasjon\n\n[Indikasjon? Full åpning, +2 under spina, påvist feilinnstilling som persisterer i 30 min, eller indikasjon for øyeblikkelig forløsning der den ikke står tangrett. Man kan gjøre manuell rotasjon på panneinstilling fra spina og ned, men dette er for de erfarne]]\n\n[Når skal man ikke forsøke å rotere manuelt?\nHodet over spina. Ikke full åpning- større sjanse for cervixrift. ]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(28,3,'3. Sørger for tom blære');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(28,4,'4.  Velger enten supinert eller pronert 5-fingers grep med riktig hånd (høyre for lille fontanelle til venstre)  og plasserer hånden korrekt.\n\n[Supinert grep? Tommel på fremre parietalben, plasserer pekefinger og langefinger på det anteriore segment av lambdoidalsuturen, nær lille fontanelle. Ringfinger og lillefinger på bakre parietalben]\n\n[Pronert/skrått grep: Hånd på tvers over mot pronert, tommel på bakre parietalben, fingre på fremre parietalben]\n\n[Når bør man fortrinnsvis velge supinert grep? Ved plan om å umiddelbart legge tang, hånden fungerer som splint til man får tangbransjen på plass. Her vil man alltid legge posteriore blad først (altså erstatte hånden med tang]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(28,5,'5. Skyver opp og begynner å flektere og rotere med pronasjonsbevegelse, klar til ri.\n[Når skal man ikke skyve opp? Hvis den står høyere enn +2]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(28,6,'6. Fortsetter å flektere og rotere fosterhodet korrekt på neste ri.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(28,7,'7. Holder hodet i ny posisjon over et par rier for å sikre at det ikke roterer tilbake til opprinnelig posisjon.');

/*next*/

INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(29,'TIL OPERATØR: STØTTE AV PERINEUM.\nDersom det er første gang man har scenarioet, forklar at du vil forsøke å simulere slutten av en fødsel med rier, der de skal støtte perineum som de ville gjort dersom de forløste. Det er viktig at de får beskjed om å KOMMUNISERE MED MOR, og be henne slutte å trykke når de mener det er på tide.\n\nHUSK Å SIMULERE AT HODET GLIR LITT FREM OG TILBAKE ET PAR GANGER I BEGYNNELSEN.\n\nLESES HØYT: SETT 8, KASUSTIKK 4:\nP0, til termin. Du tilkalles når hun har trykket en time. Hodet står da på bekkenbunn, og du har økt dryppet og optimaliserer trykkingen over de neste par riene. Du føler at hodet nå kommer.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(29,1,'1. Starter støtting på riktig tidspunkt\n[SPØR: Når skal man begynne å støtte aktivt? Når hodet står i utskjæringen og ikke glir tilbake mellom riene]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(29,2,'2. Instruerer mor i å slutte å trykke på riktig tidspunkt.\n[SPØR: Når ber du mor slutte å trykke? Når hodet står i utskjæringen og ikke glir tilbake mellom ri. Skal da ikke trykke på neste ri. Hvis det ikke er fremgang, trykker hun forsiktig til man ser pannen- skal derfra aldri trykke]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(29,3,'3. Når pannen er synlig får den stå over pågående ri.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(29,4,'4. Leder hodet frem uten trykking på neste ri.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(29,5,'5. Kontrollerer fart og retning av forløsningen over perineum.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(29,6,'6. Vurderer episiotomi.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(29,7,'7. Ber assistent støtte perineum når skuldre skal forløses.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(29,8,'8. Har utført kontinuerlig, aktiv og fast støtte til barnet er forløst. Ved behov for å utføre flere oppgaver, er det bedt om assistanse.');

/*next*/

INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(30,'TIL OPERATØR: STØTTE AV PERINEUM.\nHUSK Å SIMULERE AT HODET GLIR LITT FREM OG TILBAKE ET PAR GANGER I BEGYNNELSEN.\n\nLESES HØYT: SETT 8, KASUSTIKK 5:\nP0, uke 41+2. Du ble tilkalt for å vurdere posisjon, og fant en occiput anterior med lille fontanelle kl 2 og pilsømmen avveket ned mot venstre. Du har gjort en manuell rotasjon, og hodet kommer nå fint ned over de neste to riene. Du kjenner hodet nå kommer.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(30,1,'1. Starter støtting på riktig tidspunkt\n[LA HODET GLI FREM OG TILBAKE PÅ ET PAR RIER, OG SÅ BLI STÅENDE I UTSKJÆRINGEN]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(30,2,'2. Instruerer mor i å slutte å trykke på riktig tidspunkt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(30,3,'3. Når pannen er synlig får den stå over pågående ri.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(30,4,'4. Leder hodet frem uten trykking på neste ri.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(30,5,'5. Kontrollerer fart og retning av forløsningen over perineum.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(30,6,'6. Vurderer episiotomi.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(30,7,'7. Ber assistent støtte perineum når skuldre skal forløses.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(30,8,'8. Har utført kontinuerlig, aktiv og fast støtte til barnet er forløst. Ved behov for å utføre flere oppgaver, er det bedt om assistanse.');

/*Creating Session*/
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(8,26,1,1);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(8,27,1,2);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(8,28,1,3);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(8,29,1,4);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(8,30,1,5);

INSERT INTO Session(session_id)VALUES(9);

INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(31,'TIL OPERATØR: STØTTING AV PERINEUM.\nDersom det er første gang man har scenarioet, forklar at du vil forsøke å simulere slutten av en fødsel med rier, der de skal støtte perineum som de ville gjort dersom de forløste. \nDet er viktig at de får beskjed om å KOMMUNISERE MED MOR, og be henne slutte å trykke når de mener det er på tide.\n\nHUSK Å SIMULERE AT HODET GLIR LITT FREM OG TILBAKE ET PAR GANGER I BEGYNNELSEN.\n\nLESES HØYT: SETT 9, KASUSTIKK 1:\nP0, indusert på overtid. Du tilkalles når hun har trykket en time. Det er nå patologisk CTG og en signifikant varsling. Hodet står da på bekkenbunn, og du har økt dryppet og trukket hodet frem med ett drag på vakuum. Du føler at hodet nå kommer, og du fjerner koppen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(31,1,'1. Starter støtting på riktig tidspunkt\n[SPØR: Når skal man begynne å støtte aktivt? Når hodet står i utskjæringen og ikke glir tilbake mellom riene]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(31,2,'2. Instruerer mor i å slutte å trykke på riktig tidspunkt.\n[SPØR: Når ber du mor slutte å trykke? Når hodet står i utskjæringen og ikke glir tilbake mellom ri. Skal da ikke trykke på neste ri. Hvis det ikke er fremgang, trykker hun forsiktig til man ser pannen- skal derfra aldri trykke]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(31,3,'3. Når pannen er synlig får den stå over pågående ri.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(31,4,'4. Leder hodet frem uten trykking på neste ri.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(31,5,'5. Kontrollerer fart og retning av forløsningen over perineum.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(31,6,'6. Vurderer episiotomi.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(31,7,'7. Ber assistent støtte perineum når skuldre skal forløses.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(31,8,'8. Har utført kontinuerlig, aktiv og fast støtte til barnet er forløst. Ved behov for å utføre flere oppgaver, er det bedt om assistanse.');

/*next*/

INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(32,'TIL OPERATØR: STØTTING AV PERINEUM.\nHUSK Å SIMULERE AT HODET GLIR LITT FREM OG TILBAKE ET PAR GANGER I BEGYNNELSEN.\n\nLESES HØYT: SETT 9, KASUSTIKK 2:\nP0, indusert til termin grunnet hypertensjon. Hun har hatt et grensehøyt trykk under trykkingen, men det har gått litt tregt fremover, og hun har nå trykket i 30 minutter uten at det har skjedd så mye. Hodet har stått litt avvikende, og du har lagt en vakuum og fått korrigert feilinnstillingen. Du føler nå at hodet kommer, og fjerner koppen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(32,1,'1. Starter støtting på riktig tidspunkt');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(32,2,'2. Instruerer mor i å slutte å trykke på riktig tidspunkt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(32,3,'3. Når pannen er synlig får den stå over pågående ri.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(32,4,'4. Leder hodet frem uten trykking på neste ri.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(32,5,'5. Kontrollerer fart og retning av forløsningen over perineum.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(32,6,'6. Vurderer episiotomi.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(32,7,'7. Ber assistent støtte perineum når skuldre skal forløses.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(32,8,'8. Har utført kontinuerlig, aktiv og fast støtte til barnet er forløst. Ved behov for å utføre flere oppgaver, er det bedt om assistanse.');

/*next*/

INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(33,'TIL OPERATØR: PUDENDAL\n\nHODET STÅR til spina.\n\nLESES HØYT: SETT 9, KASUSTIKK 3:\nP0, til termin. Spontan start av fødselen. Har fått EDA, som har halvsidig effekt. Hun har mye vondt baktil, og jordmor ønsker at du skal sette en pudendal.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(33,1,'1. Spør etter kontraindikasjoner (følsomhet for lokalanestesi, koagulasjonsforstyrrelser)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(33,2,'2. Identifiser spina ischiadica');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(33,3,'3. Ber om riktig legemiddel (Xylocain 1%/Marcain 0,25%)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(33,4,'4. Korrekt håndtering av Kobaks nål.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(33,5,'5. Plasserer pekefinger på spina, og fører enden av introduseren mellom pekefinger og langfinger til enden treffer like nedenfor spina og fører inn nålen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(33,6,'6. Aspirerer og setter inn 2 ml av løsningen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(33,7,'7.  Flytter nålen i en vifteformet bevegelse 4 ganger uten å trekke den ut, aspirerer og setter 2 ml på hvert sted, totalt 10 ml på hver side. Alternativt føres nålen dypere inn til man har gått igjennom lig.sacrospinosus, og resten av medikamentet deponeres i en enkelt bolus der.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(33,8,'8. Trekker nålen tilbake i introduseren før man trekker introduseren ut av vagina.');

/*next*/

INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(34,'TIL OPERATØR: PUDENDAL\n\nHODET STÅR 1 under  spina.\n\nLESES HØYT: SETT 9, KASUSTIKK 4:\nP0, til termin. Spontan start av fødselen. Det har gått raskt fremover, og det har ikke vært tid til epidural.  Jordmor lurer på om du kan sette en pudendal.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(34,1,'1. Spør etter kontraindikasjoner (følsomhet for lokalanestesi, koagulasjonsforstyrrelser)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(34,2,'2. Identifiser spina ischiadica');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(34,3,'3. Ber om riktig legemiddel (Xylocain 1%/Marcain 0,25%)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(34,4,'4. Korrekt håndtering av Kobaks nål.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(34,5,'5. Plasserer pekefinger på spina, og fører enden av introduseren mellom pekefinger og langfinger til enden treffer like nedenfor spina og fører inn nålen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(34,6,'6. Aspirerer og setter inn 2 ml av løsningen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(34,7,'7.  Flytter nålen i en vifteformet bevegelse 4 ganger uten å trekke den ut, aspirerer og setter 2 ml på hvert sted, totalt 10 ml på hver side. Alternativt føres nålen dypere inn til man har gått igjennom lig.sacrospinosus, og resten av medikamentet deponeres i en enkelt bolus der.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(34,8,'8. Trekker nålen tilbake i introduseren før man trekker introduseren ut av vagina.');

/*next*/

INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(35,'TIL OPERATØR: PUDENDAL\n\nHODET STÅR 1 under spina.\n\nLESES HØYT: SETT 9, KASUSTIKK 5:\nP1, til termin. Spontan start av fødselen. Rask fremgang og tidlig trykketrang. Jordmor lurer på om du kan sette en pudendal.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(35,1,'1. Spør etter kontraindikasjoner (følsomhet for lokalanestesi, koagulasjonsforstyrrelser)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(35,2,'2. Identifiser spina ischiadica');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(35,3,'3. Ber om riktig legemiddel (Xylocain 1%/Marcain 0,25%)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(35,4,'4. Korrekt håndtering av Kobaks nål.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(35,5,'5. Plasserer pekefinger på spina, og fører enden av introduseren mellom pekefinger og langfinger til enden treffer like nedenfor spina og fører inn nålen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(35,6,'6. Aspirerer og setter inn 2 ml av løsningen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(35,7,'7.  Flytter nålen i en vifteformet bevegelse 4 ganger uten å trekke den ut, aspirerer og setter 2 ml på hvert sted, totalt 10 ml på hver side. Alternativt føres nålen dypere inn til man har gått igjennom lig.sacrospinosus, og resten av medikamentet deponeres i en enkelt bolus der.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(35,8,'8. Trekker nålen tilbake i introduseren før man trekker introduseren ut av vagina.');


/*Creating Session*/
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(9,31,1,1);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(9,32,1,2);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(9,33,1,3);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(9,34,1,4);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(9,35,1,5);

INSERT INTO Session(session_id)VALUES(10);

insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (11, 4, 7, 'TIL OPERATØR: FOSTERHODET\nDersom det er første gang de skal kjenne på fosterhodet, forklarer du at du ønsker at de skal oppgi posisjon etter ledende del, venstre/høyre, samt stasjon- for eksempel venstre occiput anterior, lille fontanelle kl 2, 3 under spina (alternativt stasjon +3)\n\n\n\nHODET STÅR i en høyre occiput anterior, lille fontanelle kl 11, pilsømmen i skråvidden, 2 under spina.\nDERSOM DE PALPERER ABDOMINALT kjennes ⅕ av hodet, rygg i midtlinjen.\n\nLESES HØYT: SETT 10, KASUSTIKK 1:\nP0, til termin. Gått noe tregt fremover, og det ble hengt opp et drypp på 7 cm, som nå går på 120. Du tilkalles når hun har trykket i 50 minutter.');
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (12, 10, 7, 'TIL OPERATØR: FOSTERHODET\n\nHODET STÅR i en venstre occiput transvers, med lille fontanelle kl 3, hodet 2 under spina.\nDERSOM DE PALPERER ABDOMINALT kjenner de ⅕ av hodet, rygg mot venstre.\n\nFORKLAR DEM ETTER PALPASJON hvordan de fleste tverrstander vil løse seg selv med rotasjon, men at en persisterende dyp tverrstand ikke kan fødes med mindre det dreier seg om et prematurt barn. Man må da enten hjelpe med manuell rotasjon, vakuum, eller rotasjonstang, for dem som behersker det.  \nDet kan være lett å ta feil av en asynklitisme og en tverrstand, men til forskjell fra en asynklitisme, ligger pilsømmen i tverrvidden, og man vil ofte kunne kjenne ørene på barnet både over og under.\n\nLESES HØYT: SETT 10, KASUSTIKK 2:\nP1, til termin. Rask fremgang i fødsel til full åpning. Du tilkalles av jordmor når hun har trykket i 30 minutter uten særlig fremgang. Hun ønsker en vurdering av hodets posisjon.');
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (13, 23, 4, 'TIL OPERATØR: FOSTERHODET\n\nHODET STÅR i en høyre sinciput transvers, med frontalben og store fontanelle kl 9, 1 over spina.\nDERSOM DE PALPERER ABDOMINALT kjenner de ⅗ av hodet, rygg mot venstre.\n\nFORKLAR DEM ETTER PALPASJON hvordan sinciputen presenterer med den ugunstige fronto-occipitale diameteren (ca 12 cm), som er mye mer enn den gunstige bakhodediameteren (9,5 cm). For at sinciputen skal kunne passere spina (10-11 cm), må den derfor helst flektere til en bakhode. Alternativt kan den deflektere ytterligere over i en panne (som heller ikke klarer å passere), eller et ansikt (som kan passere).\n\nLESES HØYT: SETT 10, KASUSTIKK 3:\nP1, indusert på overtid.  Det har vært langsom, men akseptabel fremgang i fødslen. Ved full åpning sto hodet til spina. Det har nå vært vaktskifte, og påtroppende jordmor ringer deg. Hun synes det er vanskelig å avgjøre hvor hodet står, og ønsker at du skal komme og vurdere.');
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (14, 9, 7, 'TIL OPERATØR: FOSTERHODET\n\nHODET STÅR i en høyre occiput posterior med lille fontanelle kl 8, 2 under spina.\nDERSOM DE PALPERER ABDOMINALT kjenner de ⅕  av hodet, rygg mot  høyre.\n\nLESES HØYT: SETT 10, KASUSTIKK 4:\nP0, indusert på overtid.  Langsom fremgang, sliten mor. Har fått EDA med god effekt. Dryppet går på 150. Du tilkalles når hun har trykket i 45 minutter. Jordmor synes det er lite fremgang, og vil gjerne at du vurderer posisjon.');
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (15, 8, 7, 'TIL OPERATØR: FOSTERHODET\n\nHODET STÅR i en høyre occiput posterior med lille fontanelle kl 7, 2 under spina.\nDERSOM DE PALPERER ABDOMINALT kjenner de ⅕  av hodet, rygg er vanskelig å vurdere.\n\nLESES HØYT: SETT 10, KASUSTIKK 5:\nP0, til termin.  Spontan start av fødsel. Langsom, men akseptabel fremgang. Fikk drypp på 7 cm, hun har nå gode rier. Du tilkalles når det har vært full åpning i 1 time. Jordmor ønsker at du vurderer posisjon før man starter trykking.');

/*Creating Session*/
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(10,11,0,1);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(10,12,0,2);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(10,13,0,3);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(10,14,0,4);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(10,15,0,5);

/*
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(5,'');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(,,'');
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (11, 0, 0, '');
*/
