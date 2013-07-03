drop table IF EXISTS CandidateCaseProcedureOption;
drop table IF EXISTS CandidateCaseProcedureGlobal;
drop table IF EXISTS CandidateCaseProcedure;
drop table IF EXISTS CaseProcedureOption;
drop table IF EXISTS CaseProcedure;
drop table IF EXISTS CandidateCaseHead;
drop table IF EXISTS CaseHead;
drop table IF EXISTS BuildNumber;
drop table IF EXISTS CurrentUser;
drop table IF EXISTS SessionState;
drop table IF EXISTS SessionCase;
drop table IF EXISTS `Session`;
DROP TABLE IF EXISTS Candidate;
DROP TABLE IF EXISTS Operator;
DROP TABLE IF EXISTS Hospital;
DROP TABLE IF EXISTS ObstrepSession;





commit;

CREATE TABLE Hospital (
hospital_id int(11) NOT NULL AUTO_INCREMENT,
name varchar(50) NOT NULL,
PRIMARY KEY (`hospital_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO Hospital(name) values ("Debug Hospital 1");
INSERT INTO Hospital(name) values ("Debug Hospital 2");
INSERT INTO Hospital(name) values ("Haugesund Sjukehus");

CREATE TABLE Operator (
operator_id int(11) NOT NULL AUTO_INCREMENT,
firstname varchar(50) NOT NULL DEFAULT '',
lastname varchar(50) NOT NULL DEFAULT '',
username varchar(50) NOT NULL,
pwdhash varchar(64) NOT NULL DEFAULT '',
pwdsalt varchar (32) NOT NULL DEFAULT '',
hospital_id int(11),
PRIMARY KEY (`operator_id`),
CONSTRAINT `fkOperatorHospital` 
FOREIGN KEY (`hospital_id`) 
REFERENCES `Hospital`(`hospital_id`),
CONSTRAINT UNIQUE KEY (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO Operator(firstname, lastname, username, pwdhash, pwdsalt, hospital_id) values ("Torunn", "Eikeland", "torunn.eikeland@gmail.com", "bf3992fa63ffc186e43865194a6997b71af11fea1b8252ef2ac56fe0c0a67026", "509e4221d3d8620efed9c418689cb122", 1);
INSERT INTO Operator(firstname, lastname, username, pwdhash, pwdsalt, hospital_id) values ("Johanne Kolvik", "Iversen", "johanne.iversen@gmail.com", "bf3992fa63ffc186e43865194a6997b71af11fea1b8252ef2ac56fe0c0a67026", "509e4221d3d8620efed9c418689cb122", 1);
/*
--INSERT INTO Operator(firstname, lastname, username, pwdhash, pwdsalt, hospital_id) values ("Obstrep 2", "2L Dev", "obstrep2", "ff94d87cedeaf39c7b9db21fa4d89d969256234b65081fd94c04b77ef0546dab", "08681f285d064ebe4d8789cfc574b413", 1);
--INSERT INTO Operator(firstname, lastname, username, pwdhash, pwdsalt, hospital_id) values ("Obstrep 3", "2L Dev", "obstrep3", "ff94d87cedeaf39c7b9db21fa4d89d969256234b65081fd94c04b77ef0546dab", "08681f285d064ebe4d8789cfc574b413", 2);
*/

CREATE TABLE ObstrepSession (
session_guid varchar(40) NOT NULL,
session_type ENUM('operator', 'hospital') NOT NULL,
ref_id int(11) NOT NULL,
PRIMARY KEY (`session_guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE Candidate (
candidate_guid varchar(80) NOT NULL,
firstname varchar(50) NOT NULL DEFAULT '',
lastname varchar(50) NOT NULL DEFAULT '',
hospital_id int(11),
modified timestamp NOT NULL,
lastactive timestamp NOT NULL,
PRIMARY KEY (`candidate_guid`),
CONSTRAINT `fkCandidateHospital` 
FOREIGN KEY(`hospital_id`) 
REFERENCES `Hospital`(`hospital_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE CaseHead(
casehead_id int(11) NOT NULL AUTO_INCREMENT,
fixPosition int(11) NOT NULL,
fixStation int(11) NOT NULL,
description text NOT NULL DEFAULT '',
/*active tinyint(1) NOT NULL DEFAULT 1,*/
modified TIMESTAMP,
PRIMARY KEY (`casehead_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


CREATE TABLE CaseProcedure(
caseprocedure_id int(11) NOT NULL AUTO_INCREMENT,
description text NOT NULL DEFAULT '',
modified TIMESTAMP,
PRIMARY KEY (`caseprocedure_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


CREATE TABLE CaseProcedureOption(
caseprocedure_id int(11) NOT NULL,
option_id int(11) NOT NULL,
otext text NOT NULL DEFAULT '',
CONSTRAINT FOREIGN KEY(`caseprocedure_id`) REFERENCES `CaseProcedure`(`caseprocedure_id`),
CONSTRAINT UNIQUE KEY (`caseprocedure_id`,`option_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


CREATE TABLE Session (
session_id int(11) PRIMARY KEY
)ENGINE=InnoDB DEFAULT CHARSET=utf8;


CREATE TABLE SessionState(
session_id int(11),
operator_id int(11) NOT NULL,
candidate_guid varchar(80) NOT NULL,
started bigint NOT NULL,
lastactive bigint NOT NULL,
finished bigint NOT NULL,
synced bigint NOT NULL,
devicesession_guid varchar(40) NOT NULL,
CONSTRAINT FOREIGN KEY (`devicesession_guid`) REFERENCES `ObstrepSession`(`session_guid`),
CONSTRAINT FOREIGN KEY(`session_id`) REFERENCES `Session`(`session_id`),
CONSTRAINT FOREIGN KEY(`operator_id`) REFERENCES `Operator`(`operator_id`),
CONSTRAINT FOREIGN KEY (`candidate_guid`) REFERENCES `Candidate`(`candidate_guid`),
CONSTRAINT UNIQUE KEY(`session_id`,`operator_id`,`candidate_guid`)
)ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE SessionCase(
session_id int(11) NOT NULL,
case_id int(11) NOT NULL,
casetype int(11) NOT NULL, /*0: CaseHead 1: CaseProdecure*/
cindex int(11) NOT NULL,
CONSTRAINT FOREIGN KEY(`session_id`) REFERENCES `Session`(`session_id`),
CONSTRAINT UNIQUE KEY(`session_id`,`case_id`,`casetype`)
)ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE CandidateCaseHead (
session_id int(11) NOT NULL,
candidate_guid varchar(80) NOT NULL,
operator_id int(11) NOT NULL,
casehead_id int(11) NOT NULL,
ansposition int(11) NOT NULL,
ansstation int(11) NOT NULL,
modified bigint NOT NULL,
skipped int(11),
devicesession_guid varchar(40) NOT NULL,
CONSTRAINT FOREIGN KEY (`devicesession_guid`) REFERENCES `ObstrepSession`(`session_guid`),
CONSTRAINT FOREIGN KEY (`session_id`) REFERENCES `Session`(`session_id`),
CONSTRAINT FOREIGN KEY (`candidate_guid`) REFERENCES `Candidate`(`candidate_guid`),
CONSTRAINT FOREIGN KEY (`operator_id`) REFERENCES `Operator`(`operator_id`),
CONSTRAINT FOREIGN KEY (`casehead_id`) REFERENCES `CaseHead`(`casehead_id`),
CONSTRAINT UNIQUE KEY (`session_id`,`operator_id`,`candidate_guid`,`casehead_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE CandidateCaseProcedure (
session_id int(11) NOT NULL,
candidate_guid varchar(80) NOT NULL,
operator_id int(11) NOT NULL,
caseprocedure_id int(11) NOT NULL,
synced bigint NOT NULL,
modified bigint NOT NULL,
skipped int(11) NOT NULL,
devicesession_guid varchar(40) NOT NULL,
CONSTRAINT FOREIGN KEY (`devicesession_guid`) REFERENCES `ObstrepSession`(`session_guid`),
CONSTRAINT FOREIGN KEY (`session_id`) REFERENCES `Session`(`session_id`),
CONSTRAINT FOREIGN KEY (`candidate_guid`) REFERENCES `Candidate`(`candidate_guid`),
CONSTRAINT FOREIGN KEY (`operator_id`) REFERENCES `Operator`(`operator_id`),
CONSTRAINT FOREIGN KEY (`caseprocedure_id`) REFERENCES `CaseProcedure`(`caseprocedure_id`),
CONSTRAINT UNIQUE KEY (`session_id`,`operator_id`,`candidate_guid`,`caseprocedure_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE CandidateCaseProcedureOption (
session_id int(11) NOT NULL,
candidate_guid varchar(80) NOT NULL,
operator_id int(11) NOT NULL,
caseprocedure_id int(11) NOT NULL,
option_id int(11) NOT NULL,
answer int(11) NOT NULL,
synced bigint NOT NULL,
CONSTRAINT FOREIGN KEY (`session_id`) REFERENCES `Session`(`session_id`),
CONSTRAINT FOREIGN KEY (`candidate_guid`) REFERENCES `Candidate`(`candidate_guid`),
CONSTRAINT FOREIGN KEY (`operator_id`) REFERENCES `Operator`(`operator_id`),
CONSTRAINT FOREIGN KEY (`caseprocedure_id`) REFERENCES `CaseProcedure`(`caseprocedure_id`),
CONSTRAINT UNIQUE KEY(`session_id`,`operator_id`,`candidate_guid`,`caseprocedure_id`,`option_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE CandidateCaseProcedureGlobal (
session_id int(11) NOT NULL,
candidate_guid varchar(80) NOT NULL,
operator_id int(11) NOT NULL,
caseprocedure_id int(11) NOT NULL,
ratingindex int(11) NOT NULL,
answer int(11) NOT NULL,
synced bigint NOT NULL,
CONSTRAINT FOREIGN KEY (`session_id`) REFERENCES `Session`(`session_id`),
CONSTRAINT FOREIGN KEY (`candidate_guid`) REFERENCES `Candidate`(`candidate_guid`),
CONSTRAINT FOREIGN KEY (`operator_id`) REFERENCES `Operator`(`operator_id`),
CONSTRAINT FOREIGN KEY (`caseprocedure_id`) REFERENCES `CaseProcedure`(`caseprocedure_id`),
CONSTRAINT UNIQUE KEY (`session_id`,`operator_id`,`candidate_guid`,`caseprocedure_id`,`ratingindex`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;


