/* Case Procedures */
INSERT INTO Session(session_id)VALUES(1);

/* Case Procedure 1 */
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(1,'TS1K1:  Skulderdystoci:\nInnledende tekst:  P0, indusert på overtid. Du har forløst med en litt tung vakuum, og skuldrene følger ikke.\n\nDetaljert sjekkliste :');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(1,1,'1. Identifiserer skulderdystoci og angir høyt ryggens posisjon til teamet.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(1,2,'2. Aktiverer alarm (Bakvakt, barnelege, anestesi, jordmor nr 2) og vet på spørsmål hvor alarmen er.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(1,3,'3. Seponerer oxytocin hvis dette pågår.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(1,4,'4. Vurderer episiotomi- er det mulig?\nMc Roberts manøver (skarp fleksjon av hofter mot abdomen)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(1,5,'5. Sørger for at det utføres korrekt');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(1,6,'6. Optimaliserer pasientens posisjon (kanten av fødeseng)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(1,7,'7. Ber assistent utføre jevnt suprapubistrykk mens man selv forsøker å forløse.\nOmvendt Løvseths manøver (Modifisert Ruben II: 4.og 5. finger i posteriore aksille av posteriore skulder, tommel presser posteriort på anteriore skulder)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(1,8,'8. Utfører det korrekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(1,9,'9. Gjentar omvendt Løvsets med gyngende bevegelse på suprapubistrykket.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(1,10,'10. Gjentar Mc Roberts manøver\nBimanuell omvendt Løvsets (Hjelper til med ledige hånd for å gi ytterligere trykk på posteriore del av anteriore skulder)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(1,11,'11. Utfører det korrekt\nOmvendt Wood´s manøver (trykk på anteriore del av anteriore skulder, og posteriore del av posteriore skulder, skrur barnet ut med magen opp)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(1,12,'12. Utfører det korrekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(1,13,'13. Gir tocolyse med nitroglycerin sublingualt.\nForløser posteriore arm');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(1,14,'14. Lokaliserer korrekt arm');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(1,15,'15. Drar armen forsiktig over fosterets bryst og ansikt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(1,16,'16. Fraktur av clavicula, bilateralt hvis nødvendig.');

/* Case Procedure 2 */
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(2,'TS1K2: Setefødsel med manuell fremhjelp\nInnledende tekst: P0 til termin, spontan start av fødsel, kjent seteleie. Det har vært fin fremgang i fødsel, og hun har en velfungerende epidural. Det er nå full åpning.\n\nDetaljert sjekkliste:');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(2,1,'1. Vurderer korrekt progresjon av fødselen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(2,2,'2. Sørger for tom blære.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(2,3,'3. Løsner en fot om nødvendig når setet står på bekkenbunnen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(2,4,'4. Vurderer en episiotomi.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(2,5,'5. Når barnet er født til umbilicus, sørger for at barnet roterer ned med ryggen anteriort.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(2,6,'6. Fatter om barnets hofter med et klede med korrekt plassering av hendende.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(2,7,'7. Drar ned til scapula/en aksille er synlig.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(2,8,'8. Utfører Løvsets manøver korrekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(2,9,'9.  Lar barnet henge i 30 sekunder.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(2,10,'10. Ber assistent være klar for perineumstøtte.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(2,11,'11. Palperer posisjon og stasjon av hodet, korrigerer hvis skrått, identifiserer høytstående hode hvis tilstede.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(2,12,'12.  Utfører korrekt Mariceu-Smellie-Veits manøver når nakkeknuten (protuberantia occipitalis externa) er synlig (høyre hånd finner maxillen og appliserer lett trykk, mens venstre hånd er plassert med pekefinger og langfinger på nakkeknuten for å unngå overdreven ekstensjon i nakken, mens assistent gir symfysetrykk)');

/* Case Procedure 3 */
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(3,'TS1K3: Indre vending og uttrekking på fot av tvilling II:\nInnledene tekst: P0, uke 37, indusert grunnet økende vekstdiskrepans. Har vært fin fremgang i fødsel. TvI forløses nå av jordmor.\n\nDetaljert sjekkliste:');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(3,1,'1. Sørger for at assistent leder TvII ned i lengdeleie.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(3,2,'2. Sørger for overvåkning med ultralyd og CTG av TVII umiddelbart etter forløsning av TvI');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(3,3,'3. Sørger for at det byttes fra US2 til US1 (CTG probene).');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(3,4,'4. Bruker den sedvanlige risvekkelsen etter TvI’s fødsel til å vurdere ledende del og posisjon av TvII.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(3,5,'5. Identifiserer korrekt leie.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(3,6,'6. Responderer korrekt til leie.\n\n[Tverrleie? Indre vending: Fot identifiseres, og holdes i et fast grep. Hvis en fot ikke finnes lett, bes assistent om ultralydveiledning. Foten trekkes ned i vagina.]\n\n[Seteleie? Tar tak i fot og drar foten ned i vagina]\n\n[Hodeleie? Avventer]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(3,7,'7. Starter oxytocin når det foreligger lengdeleie.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(3,8,'8. Velger riktig videre tiltak basert på leie.\n\n[Hodeleie?Vurderer progresjon over 5 rier]\n\n[Seteleie? Holder foten fast og lar henne trykke,  evt leder ned ved tak i hoften hvis mulig]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(3,9,'9. Responderer på manglende progresjon eller dårlig fosterlyd med rask avgjørelse på videre tiltak, basert på leie og stasjon\n\n[Hodet festet? Tar vannet, Vakuum/tang]\n\n[Hodet ikke festet, men hodet kommer godt ned på ri- tar vannet på ri og evt legger vakuum/tang]\n\n[Hodet ikke festet?  Ned på operasjon- Vending og uttrekking: Fot identifiseres, og holdes i et fast grep. Hvis en fot ikke finnes lett, bes assistent om ultralydveiledning. Trekkes ut på fot, hjelper til med ekstraksjon i hoften hvis mulig.]\n\n[Seteleie? Fot skal være i operatørens grep allerede, gjør uttrekking på fot, hjelper til med ekstraksjon i hoften ved behov]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(3,10,'10. Responderer adekvat på vannavgang\n\n[Hodeleie, hodet engasjert?  Avvente, vakuum, tang]\n\n[Alt annet- forsøke å få tak i fot og gjøre vending/uttrekking. Nitro skal vurderes, særlig om rier har begynt]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(3,11,'11. Hvis man ikke lett lykkes med manuelle prosedyrer, tas raskt beslutning om å flytte ned på operasjonsstuen. Tar deretter riktig avgjørelse på hvordan man fortsetter basert på fosterlyden.\n\n[Dårlig og man allerede har forsøkt manuelle prosedyrer på fødestuen: Sectio]\n\n[Dårlig, men det er hodeleie og man har ikke forsøkt vending oppe- forsøke vending 1 gang, dersom det ikke raskt lykkes- sectio]\n\n[God:  Forsøke på nytt å gjøre vending og uttrekking i god anestesi. Hvis ikke lykkes- sectio]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(3,12,'Uttrekking på fot:\n12. Utfører adekvat traksjon nedover');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(3,13,'13. Sørger for at barnet roterer med rygg anteriort.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(3,14,'14. Utfører korrekt korrekt seteforløsning etter at barnet er født til navlestedet.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(3,15,'15. Gir korrekt perineumstøtte, hvis behov ved bruk av assistent.');

/* Case Procedure 4 */
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(4,'TS1K4:  Pudendusblokade\nInnledende tekst: P1, rask fremgang i fødsel. Hun ønsket seg opprinnelig epidural, men det har gått veldig raskt fremover, og jordmor har vurdert at det ikke er tid til å sette epidural. Hun ber deg komme for å sette en pudendal. \n\nDetaljert sjekkliste:');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,1,'1. Spør etter kontraindikasjoner (følsomhet for lokalanestesi, infeksjoner i aktuelle område, blødningsforstyrrelser)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,2,'2. Identifiser spina ischiadica');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,3,'3. Ber om riktig legemiddel (Xylocain 1%/Marcain 0,25%)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,4,'4. Korrekt håndtering av Kobaks nål.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,5,'5. Plasserer pekefinger på spina, og før enden av introduseren mellom pekefinger og langfinger til enden treffer like nedenfor spina og fører inn nålen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,6,'6. Aspirerer og setter inn 2 ml av løsningen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,7,'7. Flytter nålen i en vifteformet bevegelse 4 ganger uten å trekke den ut, aspirerer og setter 2 ml på hvert sted, totalt 10 ml på hver side.');

/* Case Procedure 5 */

INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(5,'TS1K5:  Vacuumforløsning\nInnledende tekst: P1, indusert på overtid. Det har vært noe langsom progresjon, og hun har nå trykket i 30 minutter uten ønsket progresjon.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,1,'1. Identifiserer korrekt posisjon og stasjon av fosterhodet, samt indikasjon/kontraindikasjon for vakuum.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,2,'2. Sørger for at blæren er tømt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,3,'3. Velger riktig størrelse og type kopp.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,4,'4. Plasserer korrekt koppen langs pilsømmen, med sentrum av koppen 3 cm foran lille fontanelle, og kanten av koppen langs anteriore kant av lille fontanelle.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,5,'5. Senker trykket til 0,2 kg/m2, sjekker at slimhinner er frie.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,6,'6. Senker trykket til  0,8 kg/m2 og sjekker igjen at slimhinner er frie.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,7,'7. Drar risynkront.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,8,'8. Drar i riktig vinkel i forhold til progresjonen av fødselen, mens den frie hånden støtter koppen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,9,'9.  Vurderer korrekt om det skjer en progresjon i fødselen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,10,'10. Avslutter prosedyren dersom det ikke er noen fremgang på 3 drag, 2 glipper av koppen, eller etter 20 minutter.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,11,'11. Bruker god tid på å forløse hodet.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,12,'12. Støtter perineum, enten selv eller ved bruk av assistent. Ber assistent støtte bakre skulder.');

/* Case Procedure 6 */

INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(6,'TS2K1:Tangforløsning\nInnledende tekst: P0, indusert på overtid. Du tilkalles når man har trykket i 1 time. Mor er sliten, og det har ikke vært så god progresjon som ønsket. ');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,1,'1. Identifiserer korrekt fosterhodets posisjon og stasjon, og indikasjon/kontraindikasjon for tangforløsning.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,2,'2. Sørger for at blæren er tømt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,3,'3. Setter sammen tangen først, og holder den ferdig sammensatt opp mot pasienten i den posisjon den skal anlegges.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,4,'4. Skaftet holdes med et pennetak med riktig hånd.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,5,'5. Pekefinger og langefinger på den ledige hånden føres inn og legges mot parietalbenet, for å lede tåen av tangen. Tommelen plasseres på hælen av bransjen, i det den cephaliske kurven av bransjen legges mot kurven på skallen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,6,'6. Fører korrekt inn første bransje, med vinkel og bevegelse i overensstemmelse med fosterhodets posisjon.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,7,'7. Hoveddelen av kraften for å få på plass bransjen kommer fra tommelen på hælen av bransjen, ikke fra hånden på skaftet.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,8,'8.  Ber assistent om å holde den første bransjen på plass i posisjon etter plassering.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,9,'9. Fører korrekt inn andre bransje, med vinkel og bevegelse i overensstemmelse med fosterhodets posisjon.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,10,'10.  Bruker ikke overdreven kraft hverken for å plassere eller låse tangen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,11,'11. Hvis tangen ikke låses lett, gjøres det passende justeringer.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,12,'12. Skaftene holdes i riktig vinkel på pilsømmen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,13,'13. Sjekker posisjonen av fosterhodet i relasjon til tangen (for occiput anterior skal lille fontanelle ligge midt mellom bransjene, en fingerbredde over nivået av skaftene, pilsømmen skal ligge i midtlinjen, og like mye- helst ingenting-av fenestrasjonene i bransjene skal være palpable).');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,14,'14. Korrigerer fosterhodets posisjon ved rotasjon til det står i likevidden, og justerer så bransjene hvis man fant indikasjon for det i forrige punkt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,15,'15. Utfører vektortraksjon i overrensstemmelse med bekkenets kurvatur,  med korrekte håndgrep (låsen ligger i håndflaten på den ene hånden, med langfinger mellom skaftene, den andre hånden fatter om begge skaftene og presser nedover mens man drar)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,16,'16. Vurderer episiotomi og utfører evt denne korrekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,17,'17.  Når hodet står i utskjæringen heves skaftene, men ikke mer enn 45 grader over horisontalplanet.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,18,'18. Bruker god tid på å forløse hodet.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(6,19,'19. Korrekt støtting av perineum, bruker assistent til å støtte bakre skulder.');

/* Case Procedure 7 */

INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(7,'TS2K2: Tang på sistkomne hode\nP0, spontan start av fødsel. Det har vært grei progresjon av fødsel, og du har greit forløst kroppen. Etter at barnet har fått henge 30 min, står hodet fortsatt noe høyt, og du bestemmer deg for å anlegge tang på sistkomne hode. ');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(7,1,'1. Utfører Savages manøver (kledeslynge for barnet, ber om assistent)');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(7,2,'2. Instruerer assistenten til å holde barnet, men ikke løfte for høyt over horisontalplanet.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(7,3,'3. Vurderer korrekt posisjon av fosterhodet.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(7,4,'4. Ber assistent om å føre barnets kropp mot mors høyre side.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(7,5,'5. Anlegger korrekt på venstre bransje, direkte på siden av hodet, guidet av to fingre, i korrekt vinkel basert på stasjon. Hvis man møter motstand, føres bransjen korrekt inn mer posteriort, og vandres rundt langs siden av hodet til det kommer i riktig posisjon.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(7,6,'6. Ber assistenten føre barnets kropp mot mors venstre side.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(7,7,'7. Anlegger korrekt høyre bransje.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(7,8,'8. Hviler skaftene i oppadvendt håndflate på den dominante hånden, med langfingeren i åpningen mellom skaftene.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(7,9,'9. Lar barnet hvile på skaftet, og fatter om barnets lår med høyre tommel eller lar assistent hjelpe med å holde barnet i posisjon.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(7,10,'10. Hvis hodet ikke står tangrett, roteres det til tangrett posisjon.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(7,11,'11. Utfører traksjon nedover fra sittende eller knelende posisjon i retningen av skaftene, til haken står i utskjæringen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(7,12,'12. Hever skaftene med traksjon');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(7,13,'13. Hvis motstand møtes, ber man om at assistent anlegger episiotomi.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(7,14,'14. Hvis det fortsatt er motstand, heves og senkes skaftene i en pumpe-bevegelse.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(7,15,'15. Ekstraksjon med skaftene nær horisontalplanet.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(7,16,'16. Ber om perineumstøtte fra assistent.');

/* Case Procedure 8 */

INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(8,'TS2K3: Støtting av perineum\nP0, du har lagt en vakuum på en avvikende pilsøm og dårlig progresjon. Etter 2 drag står hodet i utskjæringen, og du tar av vakuumkoppen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(8,1,'1. Starter støtting på riktig tidspunkt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(8,2,'2. Fast grep under hele prosedyren.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(8,3,'3. Kontinuerlig støtte til barnet er forløst.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(8,4,'4. Ved behov for å utføre andre oppgaver, bes det om assistanse.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(8,5,'5. Ber assistent uføre episiotomi ved behov, eller at assistent støtter mens man selv klipper.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(8,6,'6. Kontrollerer fart og retning av forløsningen over perineum.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(8,7,'7. Ber assistent støtte perineum når skuldre skal forløses.');

/* Case Procedure 9 */

INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(9,'TS2K4:  Post-partum blødning\nInnledende tekst: P0, indusert på overtid. Spontan fødsel etter et noe protrahert forløp. Du tilkalles av jordmor fordi det blør. ');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,1,'Får overblikk over situasjonen og responderer adekvat:\n1. ALLMENNTILSTAND?\n[Blek, kaldsvett?  Bakvakt,  anestesi,operasjon]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,2,'2. ALVORLIGHETSGRAD?\n[Hvordan vurderer du? Moderat 500-1000, alvorlig  >1000]\n\n[Hva gjør du hvis alvorlig? Bakvakt, anestesi,operasjon]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,3,'3. PLACENTA FORLØST?\n[Hvis nei?- bakvakt, anestesi, operasjon]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,4,'4. PLACENTA RESTER?\n[Hvis ja? Manuell uthenting hvis pasienten tolererer det]\n\n[Hva gjør du hvis ikke suksess? Bakvakt, anestesi,operasjon]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,5,'MODERAT, pågående blødning:\n5.  UMIDDELBAR ASSISTANSE: Ber om umiddelbar assistanse.\n[Hvem er i teamet? Bakvakt,1 ekstra jordmor, 1 ekstra barnepleier]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,6,'6. BLOD:  Ber jordmor 2 bestille blodprøver\n[Hvilke prøver? Hb, hct, trombocytter, screening, INR, cephotest, D-Dimer, fibrinogen]\n\n[Skal blod bestilles? (<1000: Nei. > 1000 eller frisk blødning:  Ja]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,7,'7.  UTERUSKOMPRESJON:\n[Hvem komprimerer? Barnepleier 1 og jordmor 1]\n\n[Hvor ofte skal de bytte? Hvert 1-2 minutt for å sikre effektiv kompresjon]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,8,'8. BLODTAP,PULS,BT:\n[Hvem rapporterer? Barnepleier 2]\n[Hvor ofte? Hvert 5. min]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,9,'9. 5E SYNTOCINON I.M HVIS IKKE GITT\n[Hvem administerer? Jordmor 1 gir 5E syntocinon i.m.]\n\n[Hva gjør hun etterpå? Returnerer til uterusmassasje]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,10,'10.  ETABLERE VENØS TILGANG:\n[Hvem etablerer venøs tilgang? Jordmor 1]\n\n[Hvilken tilgang skal man ha? 2 grove venefloner]\n\n[Hva er det første man gir i.v.? Rask infusjon av 1000 ml Ringer eller NaCl]\n\n[Vanskelig tilgang? Lav terskel for å tilkalle anestesi]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,11,'11. TØMMER BLÆREN\n[Hvilket kateter brukes? Permanent. Finnes frem av barnepleier 2.]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,12,'12. OXYTOCIN I.V.-FORSTERKET DRYPP\n[Hvem blander og henger opp? Jordmor 2]\n\n[Hva er blandingsforholdet? 50 IE oxytocin i 500 ml 0,9 % NaCl eller Ringer acetat]\n\n[Hva er hastigheten? Minst 150 ml/time]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,13,'Vurderer årsak til blødningen:\n13. RIFTER: Inspiserer raskt rifter og komprimerer/suturerer rifter som kan gi blødning.\n\n[Hva skal du være obs på? Inspeksjon av cervix, høye vaginalrifter]\n\n[Hvordan undersøkes cervix? Spekulum og ringtenger]\n\n[Hvis mistanke om cervixrift/høy vaginalrift? bakvakt, anestesi, operasjon]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,14,'14. RESTER: Manuell ekstraksjon av evt fortsatte placentarester/koagler på stuen hvis mulig.\n[Mistenker rester, mislykkes manuell uthenting? Bakvakt, anestesi, operasjon]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,15,'15. VURDERER METHERGIN\n[Dose?  0,2 mg i.m]\n\n[Hvor ofte? Kan gjentas hver 2. time ved effekt]\n\n[CAVE? Hypertensjon, Raynaud’s, sklerodermi]\n\n[Ingen effekt av Methergin?  Gå til annet medikament]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,16,'16. VURDERE PROSTIFENEM: 15 methyl-PGF2alpha\n[Dose? 0,25 mg i.m]\n\n[Hvor ofte? Kan gjentas hvert 15.-90.min, max 8 doser]\n\n[CAVE?  Astma]\n\n[Ingen effekt? Hvis ingen effekt etter 1-2 doser, gå videre]\n\n[Tåler ikke Methergin eller Prostifenem? Cytotec 0,2 mg x 2-3 sublingualt som enkeldose]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,17,'17: OPPSUMMERER OG REVURDERER SITUASJONEN\n\n[Pågående blødning eller blødning >1000 ml? Bakvakt, anestesi, operasjon]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,18,'ALVORLIG:\n18. BLODPRØVER gjentas.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,19,'19. PLACENTA fjernes om ikke forløst.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,20,'20. ABRASIO');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,21,'21. SUTURERER/KOMPRIMERER rifter som blør.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,22,'22. PROSTIFENEM gjentas hvis tidligere effekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,23,'23. CYCLOKAPRON  5-10 ml i.v. vurderes.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,24,'24. TRANSFUSJON:  Ved blødning > 1500 ml vurderes transfusjon.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,25,'25.  RASK,MASSIV BLØDNING:  Akutt transfusjonspakke bestilles.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,26,'26. BAKRI BALLONG besluttes');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,27,'27. LAPRATOMI besluttes');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,28,'28. B-LYNCH foreslås');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,29,'29. STEGVIS DEVASKULARISERING AV UTERUS foreslås, med ligatur av aa.uterinae og aa.ovaricae.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,30,'30. NOVO-SEVEN pakke foreslås');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(9,31,'31. HYSTEREKTOMI foreslås');

/* Case Procedure 10 */

INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(10,'TS2K5: Manuell rotasjon\nInnledende tekst: P1, spontan start av fødsel, full åpning i 1 time. Du tilkalles av jordmor som lurer på om det er occiput posterior, og hun synes hodet fortsatt står høyt. ');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(10,1,'1. Vurderer korrekt fosterhodets posisjon og stasjon');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(10,2,'2. Sørger for tom blære');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(10,3,'3. Vurderer korrekt indikasjon for manuell rotasjon');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(10,4,'4. Fører inn pronert hånd');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(10,5,'5. Plasserer pekefinger og langefinger på det anteriore segment av lambdoidalsuturen, nær lille fontanelle.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(10,6,'6. Flekterer og roterer fosterhodet korrekt');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(10,7,'7. Dersom tre-finger rotasjon ikke fungerer, forsøker femfingers rotasjon.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(10,8,'8. Fosterhodet holdes i supinert hånd, med tommelen over anteriore parietalben.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(10,9,'9. Hodet presses lett opp når kvinnen trykker på ri dersom det står under spina, og flekteres og roteres korrekt.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(10,10,'10. Holder hodet i ny posisjon over et par rier for å sikre at det ikke roterer tilbake til opprinnelig posisjon.');

/* Case Heads */

insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (1, 26, 0, 'TS3K1: Fosterhodet\nP0, spontan start av fødsel, protrahert forløp. Du tilkalles for å vurdere posisjon ');
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (2, 26, 10, 'TS3K2: Fosterhodet\nP1, protrahert forløp. Du tilkalles for å vurdere posisjon. ');
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (3, 0, 0, 'TS3K3: Fosterhodet\nP0, indusert på overtid. Trykket i 30 min, ingen fremgang. ');
insert into CaseHead(casehead_id, fixPosition, fixStation, description) VALUES (4, 0, 10, 'TS3K4: Fosterhodet\nP0, spontan start av fødsel. Trykket i 40 minutter, dårlig progresjon. ');


INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(1,1,1,1);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(1,2,1,2);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(1,3,1,3);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(1,4,1,4);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(1,5,1,5);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(1,6,1,6);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(1,7,1,7);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(1,8,1,8);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(1,9,1,9);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(1,10,1,10);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(1,1,0,11);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(1,2,0,12);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(1,3,0,13);
INSERT INTO SessionCase(session_id, case_id, casetype, cindex) VALUES(1,4,0,14);


