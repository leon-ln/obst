
obstquiz.dao.QuizDao = function(db) {
    this.db = db;
};

_.extend(obstquiz.dao.QuizDao.prototype,
{
    findNewQuizIds: function(num,userguid,callback)
    {
        this.db.transaction(
            function(tx) {
                var sql = "SELECT quizid from Quiz WHERE quizid NOT IN (SELECT quizid from QuizAvailable where userguid = ?) ORDER BY cindex LIMIT ?";

                tx.executeSql(sql, [userguid,num],
                    function(tx, results) {
                        var len = results.rows.length;
                        var quizIds = [];
                        var i = 0;

                        for (; i < len; i = i + 1) {
                            quizIds[i] = results.rows.item(i)['quizid'];
                        }

                        console.log("findNewQuizIds: %s %o",num,quizIds)  ;

                        callback(quizIds);
                    },
                    this.txErrorHandler);
            },
            this.txErrorHandler
        );
    },

    numberAvailableQuizzes: function(userguid, callback)
    {
        this.db.transaction(
            function(tx) {
                var sql = "SELECT COUNT(DISTINCT quizid) AS num FROM QuizAvailable WHERE userguid = ?";

                tx.executeSql(sql, [userguid],
                    function(tx, results) {
                        console.log("numberAvailableQuizzes: %s ",results.rows.item(0)['num']);

                        callback(results.rows.item(0)['num']);
                    },
                    this.txErrorHandler);
            },
            this.txErrorHandler
        );
    },

    findImagesByQuestion: function(questionId,callback)
    {
        this.db.transaction(
            function(tx) {
                var sql = "SELECT * FROM QuestionImage WHERE questionid = ? order by cindex";

                tx.executeSql(sql, [questionId],
                    function(tx, results) {
                        var len = results.rows.length;
                        var options = [];
                        var i = 0;

                        for (; i < len; i = i + 1) {
                            options[i] = results.rows.item(i);
                        }

                        console.log("findImagesByQuestion: %s %o",questionId,options)  ;

                        callback(options);
                    },
                    this.txErrorHandler);
            },
            this.txErrorHandler
        );
    },

    findOptionsByQuestion: function(questionId,callback)
    {
        this.db.transaction(
            function(tx) {
                var sql = "SELECT * FROM QuestionOption WHERE questionid = ?";

                tx.executeSql(sql, [questionId],
                    function(tx, results) {
                        var len = results.rows.length;
                        var options = [];
                        var i = 0;

                        for (; i < len; i = i + 1) {
                            options[i] = results.rows.item(i);
                        }

                        console.log("findOptionsByQuestion: %s %o",questionId,options)  ;

                        callback(options);
                    },
                    this.txErrorHandler);
            },
            this.txErrorHandler
        );
    },

    findAnswersByQuestion: function(questionId,callback)
    {
        this.db.transaction(
            function(tx) {
                var sql = "SELECT * FROM QuestionAnswer WHERE questionid = ?";

                tx.executeSql(sql, [questionId],
                    function(tx, results) {
                        var len = results.rows.length;
                        var options = [];
                        var i = 0;

                        for (; i < len; i = i + 1) {
                            options[i] = results.rows.item(i);
                        }

                        console.log("findAnswersByQuestion: %s %o",questionId,options)  ;

                        callback(options);
                    },
                    this.txErrorHandler);
            },
            this.txErrorHandler
        );
    },

    findByAvailable: function(userguid, callback) {
        this.db.transaction(
            function(tx) {

                var sql = "SELECT q.quizid, q.cindex, q.numquestions, qa.dateavailable, max(qs.score) as score, max(qs.finished) as finished " +
                    "FROM Quiz AS q INNER JOIN QuizAvailable AS qa ON qa.quizid = q.quizid AND qa.userguid = ? " +
                    "LEFT OUTER JOIN QuizState AS qs ON q.quizid = qs.quizid GROUP BY q.quizid ORDER BY q.cindex";

                tx.executeSql(sql, [userguid],
                    function(tx, results) {
                        var len = results.rows.length,
                            quizzes = [],
                            i = 0;
                        for (; i < len; i = i + 1) {
                            quizzes[i] = results.rows.item(i);
                        }
                        callback(quizzes);
                    },
                    this.txErrorHandler);
            },
            this.txErrorHandler
        );
    },

    findById: function(id, callback) {
        this.db.transaction(
            function(tx) {
                var sql = "SELECT q.quizid, qa.dateavailable, q.cindex, q.numquestions " +
                    "FROM QuizAvailable as qa, Quiz as q WHERE qa.quizid = q.quizid AND q.quizid = ?";
                tx.executeSql(sql, [id],
                    function(tx, results) {
                        callback(results.rows.length === 1 ? results.rows.item(0) : null);
                    }
                );
            },
            this.txErrorHandler
        );
    },

    findQuestion: function(questionId, callback) {
        this.db.transaction(
            function(tx) {
                var sql = "SELECT * FROM Question WHERE questionid = ?";

                tx.executeSql(sql, [questionId],
                    function(tx, results) {
                        callback(results.rows.length === 1 ? results.rows.item(0) : null);
                    },
                    this.txErrorHandler);
            },
            this.txErrorHandler
        );
    },

    findQuestionByIndex: function(quizId, cindex, callback) {
        this.db.transaction(
            function(tx) {
                var sql = "SELECT * FROM Question WHERE quizid = ? AND cindex = ?";

                console.log("QuizDao.findQuestionByIndex: %o", [quizId, cindex]);
                tx.executeSql(sql, [quizId, cindex],
                    function(tx, results) {
                        callback(results.rows.length === 1 ? results.rows.item(0) : null);
                    },
                    this.txErrorHandler);
            },
            this.txErrorHandler
        );
    },

    findLatestQuizState: function(quizid, userguid, callback) {
        this.db.transaction(
            function(tx) {
                var sql = "SELECT quizid, userguid, currentquestionid, started, lastactive, finished, score, numquestions, synced, quizstateguid " +
                    "FROM QuizState WHERE quizid = ? AND userguid = ? AND started in (SELECT max(started) FROM QuizState WHERE quizid = ? AND userguid = ?)";

                console.log("QuizDao.findLatestQuizState: %o", [quizid,userguid,quizid,userguid]);
                tx.executeSql(sql, [quizid,userguid,quizid,userguid],
                    function(tx, results) {
                        console.log("QuizDao.findLatestQuizState: %o", results.rows);
                        callback(results.rows.length === 1 ? results.rows.item(0) : null);
                    },
                    this.txErrorHandler);
            },
            this.txErrorHandler
        );
    },

    updateUnsynced: function(tablename, callback) {
        this.db.transaction(
            function(tx) {
                var sql = "UPDATE " + tablename + " SET synced = 1 WHERE synced = 0";
                tx.executeSql(sql, null,
                    function(tx, results) { callback(); },
                    this.txErrorHandler);
            },
            this.txErrorHandler
        );
    },

    getUnsynced: function(tablename, fullRefresh, userguid, callback) {
        this.db.transaction(
            function(tx) {

                var sql = "SELECT * FROM " + tablename + " WHERE synced = 0 AND userguid = ?";

                if(fullRefresh === true)
                {
                    sql =  "SELECT * FROM " + tablename + " WHERE userguid = ?";
                }

                tx.executeSql(sql, [userguid],
                    function(tx, results) {
                        var len = results.rows.length,
                            obs = [],
                            i = 0;
                        for (; i < len; i = i + 1) {
                            obs[i] = results.rows.item(i);
                        }
                        callback(obs);
                    },
                    this.txErrorHandler);
            },
            this.txErrorHandler
        );
    },

    insertObjects: function(tableName, objects, callback) {

        var count = 0;
        var self = this;
        if(objects.length > 0)
        {
            objects.forEach(function(qo) {
                self.insertObject(tableName,qo,function() {
                    count++;

                    if(count === objects.length)
                    {
                        callback();
                    }
                });
            });
        }
        else
        {
            callback();
        }
    },

    insertObject: function(tableName, object, callback) {
        this.db.transaction(
            function(tx)
            {
                var colNames = [];
                var placeholders = [];
                var params = [];

                Object.keys(object).forEach(function(key) {
                    colNames.push(key);
                    placeholders.push(['?']);
                    params.push(object[key]);
                });

                var sql = "INSERT OR REPLACE INTO `" + tableName + "`(" + colNames.join(",") + ") VALUES(" + placeholders.join(",") + ");"

//                console.log("insertModel: %o",object);
//                console.log("insertModel: %s",sql);
//                console.log("insertModel: %o",params);
                tx.executeSql(sql, params, function(tx,results) { callback(null); });
            },
            this.txErrorHandler
        );
    },

    insertModel: function(tableName, model, callback) {
        this.insertObject(tableName,model.attributes, callback);
    },

    initialize: function(callback)
    {
        var self = this;

        callback();
    },

    txResultHandler: function(tx, result)
    {
        console.log("Tx result: %o tansaction: %o", result, tx);
    } ,

    txErrorHandler: function(tx)
    {
        console.error("Error: %s", tx.message);
    }

});


// Overriding Backbone's sync method. Replace the default RESTful services-based implementation
// with a simple local database approach.
Backbone.sync = function(method, model, options) {

var dao = new model.dao(obstquiz.db);

    console.log("Backbone.sync: %o instanceof: %s", model, model instanceof obstquiz.models.QuizState);
    console.log("Backbone.sync");

    if(model instanceof obstquiz.models.Quiz)
    {
        if(method === "read")
        {
            if(model.id)
            {
                dao.findById(model.id, function(data) {
                    options.success(data);
                });
            }
            else if(model.managerId)
            {
                dao.findByManager(model.managerId, function(data) {
                    options.success(data);
                });
            }
            else
            {
                dao.findAll(function(data) {
                    options.success(data);
                });
            }
        }
    }
    else if(model instanceof obstquiz.models.Question)
    {
        if(method === "read")
        {
            console.log("Backbone.sync: in Question.read: %s %s",model.quizId(),model.cindex());
            if(model.quizId() !== undefined && model.cindex() !== undefined)
            {
                dao.findQuestionByIndex(model.quizId(), model.cindex(),function(data) {
                    options.success(data);
                });
            }
        }
        else if(method === "create")
        {
            console.log("Backbone.sync: in Quistion.save");
            options.success(null);
        }
    }
    else if(model instanceof obstquiz.models.QuizState)
    {
        console.log("Backbone.sync: in QuizState: %s", method);

        if(method === "read")
        {
            console.log("Backbone.sync: in QuizState.read %o %o", model, model.quizId());
            if(model.quizId() && model.userGuid())
            {
                console.log("Backbone.sync: Finding quiz state");
                dao.findLatestQuizState(model.quizId(),model.userGuid(), function(data) {
                    options.success(data);
                });
            }
            else
            {
                console.log("Not a correct quizid for QuizState read")
            }
        }
        else if(method === "create")
        {
            console.log("Backbone.sync: in QuizState.save");
            dao.insertModel("QuizState",model,function() { console.log("Success save"); options.success(null); });
        }
    }

};