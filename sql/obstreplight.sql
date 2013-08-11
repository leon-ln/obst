drop table BuildNumber;
drop table Operator;
drop table CurrentUser;
drop table Candidate;
drop table CaseHead;
drop table CandidateCaseHead;
drop table SessionState;
drop table Session;
drop table SessionCase;
drop table CaseProcedure;
drop table CaseProcedureOption;
drop table CandidateCaseProcedureOption;
drop table CandidateCaseProcedureGlobal;
drop table CandidateCaseProcedure;
drop table LastPull;

CREATE TABLE BuildNumber (
forceone INTEGER PRIMARY KEY,
buildnumber INTEGER NOT NULL
);

CREATE TABLE LastPull (
forceone INTEGER PRIMARY KEY,

lastpull INTEGER NOT NULL

);


CREATE TABLE Operator (
operator_id INTEGER PRIMARY KEY AUTOINCREMENT,
firstname varchar(50) NOT NULL DEFAULT '',
lastname varchar(50) NOT NULL DEFAULT '',
hospital_id INTEGER
);

CREATE TABLE CurrentUser (
forceone INTEGER PRIMARY KEY,
operator_id INTEGER NOT NULL,
hospital_id INTEGER NOT NULL,
session varchar(120) NOT NULL,
persistent int(11) NOT NULL
);

CREATE TABLE Candidate (
candidate_guid varchar(32) NOT NULL,
firstname varchar(50) NOT NULL DEFAULT '',
lastname varchar(50) NOT NULL DEFAULT '',
hospital_id int(11),
lastactive INTEGER,
synced int(11),
UNIQUE (`candidate_guid`)
);

CREATE TABLE Session (
session_id INTEGER PRIMARY KEY,
cindex INTEGER NOT NULL
);

CREATE TABLE SessionCase(
session_id INTEGER NOT NULL,
case_id INTEGER NOT NULL,
casetype INTEGER NOT NULL,
cindex INTEGER NOT NULL,
UNIQUE (`session_id`,`case_id`,`casetype`)
);

CREATE TABLE SessionState(
session_id INTEGER,
operator_id INTEGER NOT NULL,
candidate_guid varchar(32) NOT NULL,
started INTEGER NOT NULL,
lastactive INTEGER NOT NULL,
finished INTEGER NOT NULL,
synced INTEGER NOT NULL,
UNIQUE (`session_id`,`operator_id`,`candidate_guid`)
);
CREATE INDEX SessionStateIndex ON SessionState (`operator_id`,`candidate_guid`);


CREATE TABLE CaseHead(
casehead_id INTEGER PRIMARY KEY,
fixPosition int(11) NOT NULL,
fixStation int(11) NOT NULL,
description text NOT NULL DEFAULT ''
);

CREATE TABLE CaseProcedure(
caseprocedure_id INTEGER PRIMARY KEY,
description text NOT NULL DEFAULT ''
);

CREATE TABLE CaseProcedureOption(
caseprocedure_id INTEGER NOT NULL,
option_id INTEGER NOT NULL,
otext text NOT NULL DEFAULT '',
UNIQUE (`caseprocedure_id`,`option_id`)
);

CREATE TABLE CandidateCaseProcedure (
session_id INTEGER NOT NULL,
candidate_guid varchar(32) NOT NULL,
operator_id INTEGER NOT NULL,
caseprocedure_id INTEGER NOT NULL,
synced INTEGER NOT NULL,
modified INTEGER NOT NULL,
skipped INTEGER NOT NULL,
UNIQUE (`session_id`,`operator_id`,`candidate_guid`,`caseprocedure_id`)
);

CREATE TABLE CandidateCaseProcedureOption (
session_id INTEGER NOT NULL,
candidate_guid varchar(32) NOT NULL,
operator_id INTEGER NOT NULL,
caseprocedure_id INTEGER NOT NULL,
option_id INTEGER NOT NULL,
answer INTEGER NOT NULL,
synced INTEGER NOT NULL,
UNIQUE (`session_id`,`operator_id`,`candidate_guid`,`caseprocedure_id`,`option_id`)
);

CREATE TABLE CandidateCaseProcedureGlobal (
session_id INTEGER NOT NULL,
candidate_guid varchar(32) NOT NULL,
operator_id INTEGER NOT NULL,
caseprocedure_id INTEGER NOT NULL,
ratingindex INTEGER NOT NULL,
answer INTEGER NOT NULL,
synced INTEGER NOT NULL,
UNIQUE (`session_id`,`operator_id`,`candidate_guid`,`caseprocedure_id`,`ratingindex`)
);

CREATE TABLE CandidateCaseHead (
session_id INTEGER NOT NULL,
candidate_guid varchar(32) NOT NULL,
operator_id INTEGER NOT NULL,
casehead_id INTEGER NOT NULL,
ansstation INTEGER NOT NULL,
ansposition INTEGER NOT NULL,
synced INTEGER NOT NULL,
modified INTEGER NOT NULL,
skipped INTEGER,
UNIQUE (`session_id`,`operator_id`,`candidate_guid`,`casehead_id`)
);



-- INSERT INTO "Operator" VALUES(1,'Obstrep 1','2L Dev',1);
-- INSERT INTO "Operator" VALUES(2,'Obstrep 2','2L Dev',1);
-- 
-- INSERT INTO "Candidate" VALUES('25D28413-4B65-4841-ADEA-01A7BFD0489F','Toxin','Boxin',1,-1044014832,1);
-- INSERT INTO "Candidate" VALUES('CE8F090C-0F21-4E9B-BE29-663621DE9D97','Tret','Bet',1,-712654832,1);
-- 
-- INSERT INTO "CaseHead" VALUES(1,26,0,'Example 1');
-- INSERT INTO "CaseHead" VALUES(2,26,10,'Example 2');
-- INSERT INTO "CaseHead" VALUES(3,0,0,'Example 3');
-- INSERT INTO "CaseHead" VALUES(4,0,10,'Example 4');
-- INSERT INTO "CaseHead" VALUES(5,13,5,'Example 5');
-- INSERT INTO "CaseHead" VALUES(6,5,5,'Example 6');
-- INSERT INTO "CaseHead" VALUES(7,2,7,'Example 7');
-- INSERT INTO "CaseHead" VALUES(8,3,8,'Example 8');
-- INSERT INTO "CaseHead" VALUES(9,4,9,'Example 9');
-- INSERT INTO "CaseHead" VALUES(10,25,1,'Example 10');
-- INSERT INTO "CaseHead" VALUES(11,25,1,'Star Wars is an American epic space opera franchise that consists of a film series created by George Lucas. The film series has spawned a media franchise outside the film series called the Expanded Universe including books, television series, computer and video games, and comic books. These supplements to the film trilogies have resulted in significant development of the series'' fictional universe. These media kept the franchise active in the interim between the film trilogies. The franchise portrays a universe which is in a galaxy that is described as far, far away. It commonly portrays Jedi as a representation of good, in conflict with the Sith, their evil counterpart. Their weapon of choice, the lightsaber, is commonly recognized in popular culture. The fictional universe also contains many themes, especially influences of philosophy and religion. The first film in the series was originally released on May 25, 1977, under the title Star Wars, by 20th Century Fox, and became a worldwide pop culture phenomenon, followed by two sequels, released at three-year intervals. Sixteen years after the release of the trilogy''s final film, the first in a new prequel trilogy of films was released. ');
-- 
-- INSERT INTO "CaseProcedure" VALUES(1,'Procedure example');
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(1,0,"Correctly assesses progression of birth");
-- INSERT INTO "CaseProcedureOption" VALUES(1,1,"Loosens a foot where needed if breech is at pelvic floor.");
-- INSERT INTO "CaseProcedureOption" VALUES(1,2,"Considers an episiotomy where needed");
-- INSERT INTO "CaseProcedureOption" VALUES(1,3,"Makes sure bladder is empty.");
-- INSERT INTO "CaseProcedureOption" VALUES(1,4,"When the child is born to the umbilicus, makes sure it is lead down back anterior.");
-- INSERT INTO "CaseProcedureOption" VALUES(1,5,"Takes the child by the hips with a cloth with correct placement of hands.");
-- INSERT INTO "CaseProcedureOption" VALUES(1,6,"Pulls until the scapula/one axilla are visible");
-- INSERT INTO "CaseProcedureOption" VALUES(1,7,"Correctly performs Løvseth’s maneuver to free the shoulders");
-- INSERT INTO "CaseProcedureOption" VALUES(1,8,"Allows the child to hang for 30 seconds");
-- INSERT INTO "CaseProcedureOption" VALUES(1,9,"Asks assistant to be ready for perineal support. ");
-- INSERT INTO "CaseProcedureOption" VALUES(1,10,"Performs Mariceu-Smellie-Veit’s maneuver when protuberantia occipitalis externa is visible(right hand finds the maxilla and applies gentle pressure, while left hand is placed with index and middle finger on the protuberantia occipitalis externa to avoid excessive extention of neck, while assistant applies suprapubic pressure. If head is oblique, corrects position) correctly");
-- 
-- 
-- INSERT INTO "CaseProcedure" VALUES(2,'SETT 1: Mamma Natalia\nPost-partumblødning (MN)\nTvilling (MN)\nTvilling (MN)\nPost-partumblødning (MN)\nPost-partumblødning (MN)\n\nS1K1:\nInnledende opplysninger:\nDu tilkalles til fødestuen, en flergangsføderske har født raskt, og nå blør det. Når du kommer, angir jordmor at det har blødd 400-500 ml. Kvinnen ligger på rygg i sengen, hun har ikke drypp eller epidural. Det blør fortsatt nokså friskt.
-- ');
-- 
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,0,"Får overblikk over situasjonen og responderer adekvat:\n1. ALLMENNTILSTAND?  \n[Blek, kaldsvett?  Bakvakt,  anestesi,operasjon]");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,1,"2. ALVORLIGHETSGRAD?\n[Hvordan vurderer du? Moderat 500-1000, alvorlig  >1000]\n\n[Hva gjør du hvis alvorlig? Bakvakt, anestesi,operasjon]");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,2,"3. PLACENTA FORLØST?  \n[Hvis nei?- bakvakt, anestesi, operasjon]");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,3,"4. PLACENTA RESTER?\n[Hvis ja? Manuell uthenting hvis pasienten tolererer det]\n\n[Hva gjør du hvis ikke suksess? Bakvakt, anestesi,operasjon]");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,4,"MODERAT, pågående blødning:\n5.  UMIDDELBAR ASSISTANSE: Ber om umiddelbar assistanse.\n[Hvem er i teamet? Bakvakt,1 ekstra jordmor, 1 ekstra barnepleier]");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,5,"6. BLOD:  Ber jordmor 2 bestille blodprøver\n[Hvilke prøver? Hb, hct, trombocytter, screening, INR, cephotest, D-Dimer, fibrinogen]\n\n[Skal blod bestilles? (<500 : nei, >500 eller frisk blødning : Ja] Lage blødningspakke for blodprøvebestilling!");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,6,"7.  UTERUSKOMPRESJON:\n[Hvem komprimerer? Barnepleier 1 og jordmor 1]\n\n[Hvor ofte skal de bytte? Hvert 1-2 minutt for å sikre effektiv kompresjon]");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,7,"8. BLODTAP,PULS,BT:\n[Hvem rapporterer? Barnepleier 2]\n[Hvor ofte? Hvert 5. min]");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,8,"9. 5E SYNTOCINON I.M HVIS IKKE GITT\n[Hvem administerer? Jordmor 1 gir 5E syntocinon i.m.]\n\n[Hva gjør hun etterpå? Returnerer til uterusmassasje]");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,9,"10.  ETABLERE VENØS TILGANG:  \n[Hvem etablerer venøs tilgang? Jordmor 2]\n\n[Hvilken tilgang skal man ha? 2 grove venefloner]\n\n[Hva er det første man gir i.v.? Rask infusjon av 1000 ml Ringer eller NaCl]\n\n[Vanskelig tilgang? Lav terskel for å tilkalle anestesi]");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,10,"11. TØMMER BLÆREN\n[Hvilket kateter brukes? Permanent]");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,11,"12. OXYTOCIN I.V.-FORSTERKET DRYPP\n[Hvem blander og henger opp? Jordmor 2]\n\n[Hva er blandingsforholdet? 50 IE oxytocin i 500 ml 0,9 % NaCl eller Ringer acetat]\n\n[Hva er hastigheten? Minst 150 ml/time]");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,12,"Vurderer årsak til blødningen:  \n13. RIFTER: Inspiserer raskt rifter og komprimerer/suturerer rifter som kan gi blødning.\n[Hva skal du være obs på? Inspeksjon av cervix, høye vaginalrifter]\n\n[Hvordan undersøkes cervix? Spekulum og ringtenger]\n\n[Hvis mistanke om cervixrift/høy vaginalrift? bakvakt, anestesi, operasjon]");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,13,"14. RESTER: Manuell ekstraksjon av evt fortsatte placentarester/koagler på stuen hvis mulig.\n[Mistenker rester, mislykkes manuell uthenting? Bakvakt, anestesi, operasjon]");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,14,"15. VURDERER METHERGIN\n[Dose?  0,2 mg i.m]\n\n[Hvor ofte? Kan gjentas hver 2. time ved effekt]\n\n[CAVE? Hypertensjon, Raynaud’s, sklerodermi]\n\n[Ingen effekt av Methergin?  Gå til annet medikament]");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,15,"16. VURDERE PROSTIFENEM: 15 methyl-PGF2alpha\n[Dose? 0,25 mg i.m]\n\n[Hvor ofte? Kan gjentas hvert 15.-90.min, max 8 doser]\n\n[CAVE?  Astma]\n\n[Ingen effekt? Hvis ingen effekt etter 1-2 doser, gå videre]\n\n[Tåler ikke Methergin eller Prostifenem? Cytotec 0,2 mg x 4 per rektum som enkeltdose]");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,16,"17: REVURDERER SITUASJONEN\n[Pågående blødning eller blødning >1000 ml? Bakvakt, anestesi, operasjon]\n\n[Hvem blir med? Bakvakt, barnepleier 2 blir med, fortsetter å estimere blodtap. ]");
-- 
-- INSERT INTO "CaseProcedureOption" VALUES(2,17,"ALVORLIG:\n18. BLODPRØVER gjentas.");
-- INSERT INTO "CaseProcedureOption" VALUES(2,18,"19. PLACENTA fjernes om ikke forløst.");
-- INSERT INTO "CaseProcedureOption" VALUES(2,19,"20. ABRASIO");
-- INSERT INTO "CaseProcedureOption" VALUES(2,20,"21. SUTURERER/KOMPRIMERER rifter som blør.");
-- INSERT INTO "CaseProcedureOption" VALUES(2,21,"22. PROSTIFENEM gjentas hvis tidligere effekt.");
-- INSERT INTO "CaseProcedureOption" VALUES(2,22,"23. CYCLOKAPRON  5-10 ml i.v. vurderes.");
-- INSERT INTO "CaseProcedureOption" VALUES(2,23,"24. TRANSFUSJON:  Ved blødning > 1500 ml vurderes transfusjon.");
-- INSERT INTO "CaseProcedureOption" VALUES(2,24,"25.  RASK,MASSIV BLØDNING:  Blodbankslege konsulteres og akutt transfusjonspakke bestilles.");
-- INSERT INTO "CaseProcedureOption" VALUES(2,25,"26. Bakri ballong");
-- INSERT INTO "CaseProcedureOption" VALUES(2,26,"27. Beslutter lapratomi");
-- INSERT INTO "CaseProcedureOption" VALUES(2,27,"28. Foreslår B-lynch");
-- INSERT INTO "CaseProcedureOption" VALUES(2,28,"29. Foreslår stegvis devaskularisering av uterus med ligatur av aa.uterinae og aa.ovaricae.");
-- INSERT INTO "CaseProcedureOption" VALUES(2,29,"30. Foreslår Novo-Seven pakke i samråd med blodbankslege");
-- INSERT INTO "CaseProcedureOption" VALUES(2,30,"31. Foreslår hysterektomi.");



-- INSERT INTO SessionCase VALUES(1,1,1,1);
-- INSERT INTO SessionCase VALUES(1,2,1,2);
-- INSERT INTO SessionCase VALUES(1,1,0,3);
-- INSERT INTO SessionCase VALUES(2,3,0,1);
-- INSERT INTO SessionCase VALUES(2,4,0,2);
-- INSERT INTO SessionCase VALUES(3,5,0,1);
-- INSERT INTO SessionCase VALUES(3,6,0,2);
-- INSERT INTO SessionCase VALUES(4,7,0,1);
-- INSERT INTO SessionCase VALUES(4,8,0,2);
-- INSERT INTO SessionCase VALUES(5,9,0,1);
-- INSERT INTO SessionCase VALUES(5,10,0,2);
-- INSERT INTO SessionCase VALUES(6,11,0,1);

INSERT OR REPLACE INTO Session select session_id from SessionCase;

