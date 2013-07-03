/*Next*/
delete from CaseProcedureOption where caseprocedure_id = 4;
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(4,'Til operatør: TVILLINGER. Dersom det er første gang man har tvillingscenario, forklarer du at dersom man ønsker assistanse eller utstyr, må dette bes spesifikt om.\n\nVær klar over at kondomen sprekker lett, dette blir da som en vannavgang.\nDenne tvillingen ligger i et TVERRLEIE.\n\nLeses høyt:  SETT 1, KASUSTIKK 4:\nAndregangsføderske med dichoreale, diamnionale tvillinger. Spontan start av fødsel i uke 37.\n Jordmor er i gang med å forløse tvilling 1.');


INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,1,'1. Sørger for at det finnes nitro, oxytocindrypp, Pipers tang og ultralyd på stuen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,2,'2. Anestesi og barnelege på fødegangen.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,3,'3. Sørger for at assistent leder TvII ned i lengdeleie.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,4,'4. Sørger for overvåkning med ultralyd og CTG av TVII umiddelbart etter forløsning av TvI\n[SPØR HVIS DE NEVNER CTG: Tvilling II har jo allerede overvåkning, skal jeg bare la den være?\nNei, bytte fra US2 til US1]');

INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,5,'5. Bruker den sedvanlige risvekkelsen etter TvI’s fødsel til å korrekt identifisere ledende del og posisjon av TvII.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,6,'6.Adekvat vurdering av videre tiltak basert på leie\n[IKKE LA DEM FÅ TAK I FOT:\nTverrleie-  får  du tak i fot? Hvis nei - forsterke epidural, be om UL veiledning]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,7,'7. Responderer adekvat på bradykardi\n[IKKE LA DEM FÅ FOT.  SI AT DET TILKOMMER EN BRADYKARDI:\nTverrleie: Forsøke vending og uttrekking. Vurderer nitro ved rier. SPØR: Hva gjør du nå dersom du ikke lett lykkes? Sectio.\nSLIPP SÅ FOTEN OG LA DEM GJØRE VENDING OG UTTREKKING]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,8,'8. Uttrekking på fot: Utfører adekvat traksjon nedover, hjelper til i hoften hvis mulig, sjekker hoftenes posisjon, for å sørge for at barnet roterer med rygg anteriort.\n[SPØR: Hvis det nå hadde vært en helt fredelig fødsel, uten rier, spontan vannavgang eller bradykardi, hva hadde du gjort når du hadde fått tak i en fot? Holder foten fast, evt leder ned på hoften, og ber jordmor ta vannet når setet er festet, starter oxytocin ved behov]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,9,'9. Utfører  korrekt seteforløsning etter at barnet er født til navlestedet.
');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(4,10,'10. Gir korrekt perineumstøtte, ved bruk av assistent. ');


/*Next*/
delete from CaseProcedureOption where caseprocedure_id = 5;
INSERT INTO CaseProcedure(caseprocedure_id, description) VALUES(5,'Til operatør: TVILLINGER.\nVær klar over at kondomen sprekker lett, dette blir da som en vannavgang.\nDenne tvillingen ligger i et SKRÅTT SETELEIE.\n\nLeses høyt:  SETT 1, KASUSTIKK 5:\nFørstegangsføderske med dichoreale, diamnionale tvillinger. Induksjon i uke 36  grunnet avflatet vekst på tvilling 2. Jordmor er i gang med å forløse tvilling 1.');

INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,1,'1. Sørger for at det finnes nitro,  oxytocindrypp, Pipers tang og ultralyd på stuen.
');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,2,'2. Anestesi og barnelege på fødegangen.
');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,3,'3. Sørger for at assistent leder TvII ned i lengdeleie.
');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,4,'4. Sørger for overvåkning med ultralyd og CTG av TVII umiddelbart etter forløsning av TvI\n[SPØR HVIS DE NEVNER CTG: Tvilling II har jo allerede overvåkning, skal jeg bare la den være?Nei, bytte fra US2 til US1]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,5,'5. Bruker den sedvanlige risvekkelsen etter TvI’s fødsel til å korrekt identifisere ledende del og posisjon av TvII.');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,6,'6. Adekvat vurdering av videre tiltak basert på leie\n[IKKE LA DEM FÅ TAK I FOT:\nSete- får du tak i fot eller setet? Hvis nei- forsterke epidural, be om UL veiledning. Be assistent lede ned i lengdeleie]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,7,'7.  Responderer adekvat på bradykardi\n[IKKE LA DEM FÅ FOT.  SI AT DET TILKOMMER EN BRADYKARDI:\nSeteleie: Uttrekking på fot. Vurderer nitro ved rier.  SPØR: Hva gjør du nå dersom du ikke lett lykkes? Sectio. SLIPP SÅ FOTEN OG LA DEM GJØRE VENDING OG UTTREKKING]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,8,'8. Uttrekking på fot: Utfører adekvat traksjon nedover, hjelper til i hoften hvis mulig, sjekker hoftenes posisjon, for å sørge for at barnet roterer med rygg anteriort.\n[SPØR: Hvis det nå ikke hadde vært rier, spontan vannavgang eller bradykardi, hva hadde du gjort når du hadde fått tak i en fot? Holde foten fast, evt lede ned på hoften, be jordmor ta vannet når setet er festet, starte oxytocin ved behov]');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,9,'9. Utfører  korrekt seteforløsning etter at barnet er født til navlestedet.
');
INSERT INTO CaseProcedureOption(caseprocedure_id, option_id, otext) VALUES(5,10,'10. Gir korrekt perineumstøtte, ved bruk av assistent.
');




