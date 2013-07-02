drop table IF EXISTS QuestionOption;
drop table IF EXISTS QuestionAnswer;
drop table IF EXISTS Question;

drop table IF EXISTS QuestionUserAnswer;
drop table IF EXISTS QuestionUserAnswerSum;

drop table IF EXISTS CurrentUser;

drop table IF EXISTS Quiz;
drop table IF EXISTS QuizAvailable;
drop table IF EXISTS QuizState;


CREATE TABLE CurrentUser (
user_guid varchar(36) NOT NULL,
session varchar(120) NOT NULL,
username varchar(50) NOT NULL DEFAULT '',
password varchar(64) NOT NULL,
salt varchar(32) NOT NULL,
role ENUM('admin', 'normal'),
PRIMARY KEY (`username`)
);

insert into CurrentUser(user_guid, session, username, password, salt, role) values("","","lars","6ed730e2f1f2fda71e10f03ab1c93f343eb6b66af3bbec34fde7d4f728390593","41f342bacf618a77880dbb0762c1addd","admin");
insert into CurrentUser(user_guid, session, username, password, salt, role) values ("","","leon","2a5204bbab44754743e5e030e498d04e92d93c297e4fd43876afd8b87582b7d7","cfad47b2d9e1d7f62d315aabca0f75d1","admin");


CREATE TABLE Quiz (
quiz_id int(11) NOT NULL AUTO_INCREMENT,
name varchar(100) NOT NULL DEFAULT "",
modified timestamp,
deployed tinyint(1) DEFAULT 0,
enabled tinyint(1) DEFAULT 0,
PRIMARY KEY (`quiz_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


CREATE TABLE QuizAvailable (
quiz_id int(11) NOT NULL,
user_guid varchar(80) NOT NULL,
dateavailable bigint NOT NULL,
synced bigint NOT NULL,
/*FOREIN KEY (`quiz_id`) REFERENCES `Quiz`(`quiz_id`),*/
CONSTRAINT UNIQUE KEY (`quiz_id`,`user_guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE QuizState (

quizstate_guid varchar(80) NOT NULL,
quiz_id int(11) NOT NULL,
user_guid varchar(80) NOT NULL,
currentquestion_id int(11) NOT NULL,
started bigint NOT NULL,
lastactive bigint NOT NULL,
finished bigint NOT NULL,
score int(11) NOT NULL,
numquestions int(11) NOT NULL,
synced bigint NOT NULL,
/*FOREIN KEY (`quiz_id`) REFERENCES `Quiz`(`quiz_id`),*/
CONSTRAINT UNIQUE KEY (`quiz_id`,`user_guid`, `started`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


CREATE TABLE Question(
question_id int(11) NOT NULL AUTO_INCREMENT,
quiz_id int(11) NOT NULL,
qtext text NOT NULL DEFAULT '',
explanation text NOT NULL DEFAULT '',
cindex int(11) NOT NULL,
PRIMARY KEY (`question_id`),
/*FOREIN KEY (`quiz_id`) REFERENCES `Quiz`(`quiz_id`),*/
CONSTRAINT UNIQUE KEY (`quiz_id`,`question_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


CREATE TABLE QuestionUserAnswer(
quizstate_guid varchar(80) NOT NULL,
quiz_id int(11) NOT NULL,
question_id int(11) NOT NULL,
user_guid varchar(80) NOT NULL,
answer bigint NOT NULL,
stamp bigint NOT NULL,
synced bigint NOT NULL,
/*FOREIN KEY (`quiz_id`) REFERENCES `Quiz`(`quiz_id`),*/
CONSTRAINT UNIQUE KEY (`quiz_id`,`question_id`,`user_guid`,`stamp`,`answer`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


CREATE TABLE QuestionUserAnswerSum(
quizstate_guid varchar(80) NOT NULL,
quiz_id int(11) NOT NULL,
question_id int(11) NOT NULL,
user_guid varchar(80) NOT NULL,
correct int(11) NOT NULL,
stamp bigint NOT NULL,
synced bigint NOT NULL,
/*FOREIN KEY (`quiz_id`) REFERENCES `Quiz`(`quiz_id`),*/
CONSTRAINT UNIQUE KEY (`quiz_id`,`question_id`,`user_guid`,`stamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;



CREATE TABLE QuestionAnswer(

question_id int(11) NOT NULL,
answer_id int(11) NOT NULL,
FOREIGN KEY (`question_id`) REFERENCES `Question`(`question_id`),
CONSTRAINT UNIQUE KEY (`question_id`,`answer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


CREATE TABLE QuestionOption(

question_id int(11) NOT NULL,
option_id int(11) NOT NULL,
otext text NOT NULL DEFAULT '',
FOREIGN KEY (`question_id`) REFERENCES `Question`(`question_id`),
CONSTRAINT UNIQUE KEY (`question_id`,`option_id`)

);

/*
insert into Quiz(quiz_id, name) values(1, "Demo Quiz 1");
insert into Quiz(quiz_id, name) values(2, "Demo Quiz 2");


insert into Question(quiz_id,question_id,cindex,qtext,explanation) values(1,1,1,"P0, grav adipositas. Det er full åpning, og du tilkalles for å vurdere fosterhodets stilling. Du klarer ikke å kjenne hvor ryggen ligger ved abdominal palpasjon. Det er også vanskelig å vurdere 5/5, men du synes du kjenner ⅗ av hodet. Du palperer en fontanelle kl 1, vanskelig å kjenne om det er store eller lille.\n Hva er det første du bør gjøre her for å øke treffsikkerheten palpatorisk?","Det er (nesten) alltid lettest å vurdere baktil, fordi det er mer plass. Det er i tillegg som regel mindre ubehagelig for kvinnen. Det beste er derfor å ha som hovedregel at man etter å ha identifisert pilsøm (eller konkludert med at man ikke finner pilsømmen), går baktil og leter etter landemerker der.");
insert into QuestionOption(question_id,option_id,otext) values(1,0,"Følge sømmene ut fra fontanellen");
insert into QuestionOption(question_id,option_id,otext) values(1,1,"Følge pilsømmen posteriort for å finne den andre fontanellen");
insert into QuestionOption(question_id,option_id,otext) values(1,2,"Kjenner etter øyne");
insert into QuestionOption(question_id,option_id,otext) values(1,3,"Kjenner etter ører");
insert into QuestionAnswer(question_id, answer_id) values(1,1);


insert into Question(quiz_id,question_id,cindex,qtext,explanation) values(1,2,2,"Du palperer pilsømmen baktil, som et smilefjes. Hva betyr det?","En god huskeregel er at fremre asynklitisme er et blidt smilefjes, forenelig med “happy ending” (vaginal fødsel). Bakre asynklitisme er et surt fjes, ikke forenelig med vaginal forløsning.");
insert into QuestionOption(question_id,option_id,otext) values(2,0,"Fremre asynklitisme");
insert into QuestionOption(question_id,option_id,otext) values(2,1,"Bakre asynklitisme");
insert into QuestionOption(question_id,option_id,otext) values(2,2,"Dyp tverrstand");
insert into QuestionAnswer(question_id, answer_id) values(2,0);

insert into Question(quiz_id,question_id,cindex,qtext,explanation) values(1,3,3,"Hva er  WHO´s tidsgrense for intervensjon på grunn av retinert/fastsittende placenta (i fravært av blødning)?","I følge WHO´s definisjon 60 minutter.");
insert into QuestionOption(question_id,option_id,otext) values(3,0,"45 min");
insert into QuestionOption(question_id,option_id,otext) values(3,1,"30 min");
insert into QuestionOption(question_id,option_id,otext) values(3,2,"60 min");
insert into QuestionOption(question_id,option_id,otext) values(3,3,"90 min");
insert into QuestionAnswer(question_id, answer_id) values(3,2);

insert into Question(quiz_id,question_id,cindex,qtext,explanation) values(1,4,4,"Skiller dette seg fra våre prosedyrer for intervensjon under tilsvarende forhold?","30 minutter er den vanlige grensen for videre intervensjon på sykehus som bruker “active management in third stage of labour”, dvs administrere oxytocin før placenta er løsnet, lett drag på snoren, evt uterusmassasje. Active management i tredje stadium er i den generelle obstetriske populasjonen assosiert med signifikant mindre postpartumblødninger, maternell anemi og behov for uterotone medikamenter i løpet av de første 24 timer etter fødsel. Active management er assosiert med mer smerter postpartum, samt flere episoder med vevarende småblødninger i barseltid (sannsynligvis som uttrykk for smårester) enn avventende tilnærming.");
insert into QuestionOption(question_id,option_id,otext) values(4,0,"Ja, hos oss er det 30 minutter.");
insert into QuestionOption(question_id,option_id,otext) values(4,1,"Ja, hos oss er det 15 minutter.");
insert into QuestionOption(question_id,option_id,otext) values(4,2,"Nei, hos oss er det også 60 minutter.");
insert into QuestionAnswer(question_id, answer_id) values(4,0);



insert into Question(quiz_id,question_id,cindex,qtext,explanation) values(2,5,5,"Er det en årsakssammenheng mellom occiput posterior innstilling (OP) og epidural anestesi?","Man har visst en stund at det synes å være en sammenheng mellom OP og epidural, men det har vært flere forklaringsmodeller for dette, blant annet at det vil være flere protraherte forløp og mer smerter hos kvinner som har en OP innstilling, og at det dermed vil bli flere epiduraler i OP-gruppen. Nå tyder imidlertid studier på at epidural som selvstendig faktor faktisk øker sjansen for at barnet fødes i en OP. Man antar dette skyldes at relaksjon av bekkenmuskulaturen fører til at den normale rotasjonen til en occiput anterior (OA) ikke finner sted, eller at man får en malrotasjon fra en OA til en OP. (Kilde: Up-to-date- Management of fetus in the Occiput Posterior Position).");
insert into QuestionOption(question_id,option_id,otext) values(5,0,"Mange har feilaktig trodd det, fordi flere kvinner med OP vil be om epidural på grunn av smerter/protrahert forløp.");
insert into QuestionOption(question_id,option_id,otext) values(5,1,"Ja, flere kvinner med epidural vil få et barn i OP fordi relaksjon av bekkenmuskler gir malrotasjon under fødsel.");
insert into QuestionOption(question_id,option_id,otext) values(5,2,"Det er ingen sammenheng mellom epidural anestesi og OP.");
insert into QuestionAnswer(question_id, answer_id) values(5,1);

insert into Question(quiz_id,question_id,cindex,qtext,explanation) values(2,6,6,"P3, kommer inn i uke 33 med spontan vannavgang, 7 cm åpning, sterke rier og nyoppdaget sete. Man rekker så vidt å få henne i fødeseng før barnet er født til navlestedet. Du forløser skuldre og oppdager at cervix kun er 8 cm åpen, hodet sitter bom fast. Du forsøker å anlegge Pipers tang, men klarer ikke å få på tangbransjene. Mor er hysterisk. Hva gjør du?","10 mg diazepam vil effektivt sedere mor og dessuten ofte gjøre at hun ikke husker så mye. Man kan da lett få lagt de to nødvendige klippene i cervix. Det er viktig å legge dem kl 1 og kl 11, ikke lenger ut, da risikerer man å treffe kar. Man må etter at barnet er forløst være obs på evt blødning, og da være rask med å kjøre ned for å sy dem på operasjonsstuen. Har man lagt klippene riktig, trenger de som regel ikke sys. Det har ingen hensikt å knote med tangen på en cervix som ikke er fullstendig dilatert, man risikerer å skade mor betydelig. I tillegg kan man, dersom hodet er lite, og livmorhalsen tilstrekkelig uåpen, risikere å rive av deler av cervix under tangforløsning (altså cervixamputere henne), og det er ikke heldig. Nitro har svært begrenset effekt i en situasjon der cervix ikke allerede har vært fullt dilatert, og er mest aktuelt for forløsning av TvII der cervix er klappet sammen, eller der man trenger relaksjon av uterus (vending og uttrekking, manuell uthenting av placenta, uterusinversjon, sectio der det er vanskelig å forløse et sete, eller gjøre vending av tverrleie).");
insert into QuestionOption(question_id,option_id,otext) values(6,0,"Gir 10 mg diazepam i.v og anlegger et klipp i cervix kl 1 og kl 11, og forløser barnet med Mariceu-Smellie-Veit.");
insert into QuestionOption(question_id,option_id,otext) values(6,1,"Forsøker på nytt å anlegge tangbransjene, men denne gangen fra en mer posterior vinkel");
insert into QuestionOption(question_id,option_id,otext) values(6,2,"Kjører mor ned til operasjonsstuen og får lagt henne i narkose, før man på nytt forsøker å legge på tang");
insert into QuestionOption(question_id,option_id,otext) values(6,3,"Gir Nitroglycerin tbl eller spray sublingualt for å gi relaksjon av cervix, og forsøker å anlegge tangbransjene på nytt.");
insert into QuestionAnswer(question_id, answer_id) values(6,0);
*/

