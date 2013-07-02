PRAGMA foreign_keys=OFF;
BEGIN TRANSACTION;
CREATE TABLE BuildNumber (
forceone INTEGER PRIMARY KEY,
buildnumber INTEGER NOT NULL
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
lastactive BIGINT,
synced int(11),
UNIQUE (`candidate_guid`)
);
CREATE TABLE TestCase(
testcase_id INTEGER PRIMARY KEY AUTOINCREMENT,
fixPosition int(11) NOT NULL,
fixStation int(11) NOT NULL,
description text NOT NULL DEFAULT '',
active tinyint(1) NOT NULL DEFAULT 1
);
CREATE TABLE CandidateCase (
candidatecase_guid varchar(32),
candidate_guid varchar(32) NOT NULL,
operator_id INTEGER,
testcase_id int(11),
ansPosition int(11) NOT NULL,
ansStation int(11) NOT NULL,
synced int(11),
modified BIGINT,
skipped int(11),
CONSTRAINT `fkCase` 
FOREIGN KEY (`testcase_id`) 
REFERENCES `TestCase`(`testcase_id`),
UNIQUE (`candidatecase_guid`)
);
COMMIT;
