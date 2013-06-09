/**
 * User: Leon
 * Date: 2013-05-25
 * Time: 12:19
 */
function DbCreator(db)
{
    var createTableQuestionUserAnswerSum = function(t)
    {
        var sql = "CREATE TABLE IF NOT EXISTS QuestionUserAnswerSum(  " +
            "quizstateguid varchar(32) NOT NULL, " +
            "quizid INTEGER NOT NULL,  " +
            "questionid INTEGER NOT NULL,  " +
            "userguid varchar(32) NOT NULL,  " +
            "answer INTEGER NOT NULL,  " +
            "stamp INTEGER NOT NULL, " +
            "synced INTEGER NOT NULL,  " +
            "UNIQUE (`quizid`,`questionid`,`userguid`,`stamp`,`answer`)  )";

        console.log('Creating QuestionUserAnswerSum table');
        t.executeSql(sql,null,txResultHandler,txErrorHandler);
    };

    var createTableQuestionUserAnswer = function(t)
    {
        var sql = "CREATE TABLE IF NOT EXISTS QuestionUserAnswer(  " +
            "quizstateguid varchar(32) NOT NULL, " +
            "quizid INTEGER NOT NULL,  " +
            "questionid INTEGER NOT NULL,  " +
            "userguid varchar(32) NOT NULL,  " +
            "answer INTEGER NOT NULL,  " +
            "stamp INTEGER NOT NULL, " +
            "synced INTEGER NOT NULL,  " +
            "UNIQUE (`quizid`,`questionid`,`userguid`,`stamp`,`answer`)  )";

        console.log('Creating QuestionUserAnswer table');
        t.executeSql(sql,null,txResultHandler,txErrorHandler);
    };

    var createTableQuestionAnswer = function(t)
    {
        var sql = "CREATE TABLE IF NOT EXISTS QuestionAnswer(  " +
            "questionid INTEGER NOT NULL,  " +
            "answerid INTEGER NOT NULL,  " +
            "UNIQUE (`questionid`,`answerid`)  )";

        console.log('Creating QuestionAnswer table');
        t.executeSql(sql,null,txResultHandler,txErrorHandler);
    };

    var createTableQuestionImage = function(t)
    {
        var sql = "CREATE TABLE IF NOT EXISTS QuestionImage(  " +
            "questionid INTEGER NOT NULL,  " +
            "url text NOT NULL DEFAULT '',  " +
            "urlthumb text NOT NULL DEFAULT '',  " +
            "title text NOT NULL DEFAULT '',  " +
            "cindex INTEGER NOT NULL,  " +
            "UNIQUE (`questionid`,`cindex`)  )";

        console.log('Creating QuestionImage table');
        t.executeSql(sql,null,txResultHandler,txErrorHandler);
    };

    var createTableQuestionOption = function(t)
    {
        var sql = "CREATE TABLE IF NOT EXISTS QuestionOption(  " +
            "questionid INTEGER NOT NULL,  " +
            "optionid INTEGER NOT NULL,  " +
            "otext text NOT NULL DEFAULT '',  " +
            "UNIQUE (`questionid`,`optionid`)  )";

        console.log('Creating QuestionOption table');
        t.executeSql(sql,null,txResultHandler,txErrorHandler);
    };

    var createTableQuestion = function(t)
    {
        var sql = "CREATE TABLE IF NOT EXISTS Question(  " +
            "questionid INTEGER PRIMARY KEY,  " +
            "quizid INTEGER NOT NULL,  " +
            "qtext text NOT NULL DEFAULT '',  " +
            "explanation text NOT NULL DEFAULT '',  " +
            "cindex INTEGER NOT NULL,  " +
            "UNIQUE (`quizid`,`questionid`)  )";

        console.log('Creating Question table');
        t.executeSql(sql,null,txResultHandler,txErrorHandler);
    };

    var createTableQuizState = function(t)
    {
        var sql = "CREATE TABLE IF NOT EXISTS QuizState (  " +
            "quizstateguid varchar(32) NOT NULL, " +
            "quizid INTEGER NOT NULL, " +
            "userguid varchar(32) NOT NULL, " +
            "currentquestionid INTEGER NOT NULL, " +
            "started INTEGER NOT NULL, " +
            "lastactive INTEGER NOT NULL, " +
            "finished INTEGER NOT NULL, " +
            "score INTEGER NOT NULL, " +
            "numquestions INTEGER NOT NULL, " +
            "synced INTEGER NOT NULL,  " +
            "UNIQUE (`quizid`,`userguid`,`started`) )";

        console.log('Creating QuizState table');
        t.executeSql(sql,null,txResultHandler,txErrorHandler);
    };

    var createTableQuizStart = function(t)
    {
        var sql = "CREATE TABLE IF NOT EXISTS QuizStart ( " +
            "forceone INTEGER PRIMARY KEY, " +
            "startdate INTEGER NOT NULL)";

        console.log('Creating QuizStart table');
        t.executeSql(sql,null,txResultHandler,txErrorHandler);
    };

    var createTableQuizAvailable = function(t)
    {
        var sql = "CREATE TABLE IF NOT EXISTS QuizAvailable (  " +
                    "quizid INTEGER NOT NULL, " +
                    "userguid varchar(32) NOT NULL, " +
                    "dateavailable INTEGER NOT NULL, " +
                    "synced INTEGER NOT NULL,  " +
                    "UNIQUE (`quizid`,`userguid`) )";

        console.log('Creating QuizAvailable table');
        t.executeSql(sql,null,txResultHandler,txErrorHandler);
    };

    var createTableQuiz = function(t)
    {
        var sql = "CREATE TABLE IF NOT EXISTS Quiz (" +
                    "quizid INTEGER PRIMARY KEY, " +
                    "cindex INTEGER NOT NULL," +
                    "name text NOT NULL," +
                    "modified INTEGER NOT NULL," +
                    "deployed INTEGER NOT NULL," +
                    "enabled INTEGER NOT NULL," +
                    "numquestions INTEGER NOT NULL)";

        console.log('Creating Quiz table');
        t.executeSql(sql,null,txResultHandler,txErrorHandler);
    };

    var txResultHandler = function(tx, result)
    {
        console.log("Tx result: %o tansaction: %o", result, tx);
    };

    var txErrorHandler = function(tx, error)
    {
        console.error("Error: %s tansaction: %o", error.message, tx);
    };

    var M = new Migrator(db);

    this.ensureDb = function(callback)
    {
        if(M.getState() === 0)
        {
            M.setDebugLevel(Migrator.DEBUG_HIGH);
            M.migration(1, function(t){
                createTableQuiz(t);
                createTableQuizAvailable(t);
                createTableQuizStart(t);
                createTableQuestion(t);
                createTableQuestionOption(t);
                createTableQuestionImage(t);
                createTableQuestionAnswer(t);
                createTableQuizState(t);
                createTableQuestionUserAnswer(t);
                createTableQuestionUserAnswerSum(t);
            });
//            M.migration(2, function(t){
//                t.executeSql("INSERT INTO Quiz(quizid,cindex,numquestions) values(1,1,10)");
//                t.executeSql("INSERT INTO Quiz(quizid,cindex,numquestions) values(2,2,10)");
//                t.executeSql("INSERT INTO Quiz(quizid,cindex,numquestions) values(3,3,10)");
//                t.executeSql("INSERT INTO QuizAvailable(quizid,userguid,dateavailable,synced) values(1,'123','2013-03-01',0)");
//                t.executeSql("INSERT INTO QuizAvailable(quizid,userguid,dateavailable,synced) values(2,'123','2013-03-02',0)");
//                t.executeSql("INSERT INTO QuizAvailable(quizid,userguid,dateavailable,synced) values(3,'123','2013-03-03',0)");
////
////                t.executeSql("INSERT INTO QuizState(quizstate_guid, quiz_id, user_guid, currentquestion_id, started, lastactive, finished, score, numquestions, synced) values('3131313131',1,'123',1,0,0,0,0,1,0)");
////
////                t.executeSql("insert into Question(quizid,questionid,cindex,qtext,explanation) values(1,1,0,'P0, grav adipositas. Det er full åpning, og du tilkalles for å vurdere fosterhodets stilling. Du klarer ikke å kjenne hvor ryggen ligger ved abdominal palpasjon. Det er også vanskelig å vurdere 5/5, men du synes du kjenner ⅗ av hodet. Du palperer en fontanelle kl 1, vanskelig å kjenne om det er store eller lille.\n Hva er det første du bør gjøre her for å øke treffsikkerheten palpatorisk?','Det er (nesten) alltid lettest å vurdere baktil, fordi det er mer plass. Det er i tillegg som regel mindre ubehagelig for kvinnen. Det beste er derfor å ha som hovedregel at man etter å ha identifisert pilsøm (eller konkludert med at man ikke finner pilsømmen), går baktil og leter etter landemerker der.')");
////                t.executeSql("insert into QuestionOption(questionid,optionid,otext) values(1,0,'Følge sømmene ut fra fontanellen')");
////                t.executeSql("insert into QuestionOption(questionid,optionid,otext) values(1,1,'Følge pilsømmen posteriort for \"å finne den andre fontanellen')");
////                t.executeSql("insert into QuestionOption(questionid,optionid,otext) values(1,2,'Kjenner etter øyne')");
////                t.executeSql("insert into QuestionOption(questionid,optionid,otext) values(1,3,'Kjenner etter ører')");
////                t.executeSql("insert into QuestionAnswer(questionid, answerid) values(1,1)");
////
////                t.executeSql("insert into Question(quizid,questionid,cindex,qtext,explanation) values(1,2,1,'Du palperer pilsømmen baktil, som et smilefjes. Hva betyr det?','En god huskeregel er at fremre asynklitisme er et blidt smilefjes, forenelig med “happy ending” (vaginal fødsel). Bakre asynklitisme er et surt fjes, ikke forenelig med vaginal forløsning.')");
////                t.executeSql("insert into QuestionOption(questionid,optionid,otext) values(2,0,'Fremre asynklitisme')");
////                t.executeSql("insert into QuestionOption(questionid,optionid,otext) values(2,1,'Bakre asynklitisme')");
////                t.executeSql("insert into QuestionOption(questionid,optionid,otext) values(2,2,'Dyp tverrstand')");
////                t.executeSql("insert into QuestionAnswer(questionid, answerid) values(2,0)");
//            });
//        M.migration(3, function(t){
//            t.executeSql("insert into user(name, phone) values('jeremy', '555-1234')");
//            t.executeSql("update user set phone = '555-5556' where name == 'max'");
//        });

            // This executes the applicable transactions
            M.execute();
        }

        M.whenDone(callback);
    };
}