ALTER TABLE CaseProcedureOption RENAME TO CaseProcedureOption_tmp;

CREATE TABLE CaseProcedureOption(
caseprocedure_id INTEGER NOT NULL,
option_id INTEGER NOT NULL,
sub_id INTEGER NOT NULL default 0,
otext text NOT NULL DEFAULT '',
UNIQUE (`caseprocedure_id`,`option_id`,`sub_id`)
);

INSERT INTO CaseProcedureOption(caseprocedure_id,option_id,sub_id,otext) SELECT caseprocedure_id,option_id,sub_id,otext FROM CaseProcedureOption_tmp;

DROP TABLE CaseProcedureOption_tmp;