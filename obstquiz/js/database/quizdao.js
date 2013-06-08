// The Employee Data Access Object (DAO). Encapsulates logic (in this case SQL statements) to access employee data.
obstquiz.dao.QuizDao = function(db) {
    this.db = db;
};

_.extend(obstquiz.dao.QuizDao.prototype,
{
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

    findByAvailable: function(callback) {
        this.db.transaction(
            function(tx) {
                var sql = "SELECT q.quizid, qa.dateavailable, q.cindex, q.numquestions " +
                            "FROM QuizAvailable as qa, Quiz as q WHERE qa.quizid = q.quizid order by qa.dateavailable";
//                tx.executeSql(sql, ['%' + key + '%'],
                tx.executeSql(sql, null,
                    function(tx, results) {
                        var len = results.rows.length,
                            employees = [],
                            i = 0;
                        for (; i < len; i = i + 1) {
                            employees[i] = results.rows.item(i);
                        }
                        callback(employees);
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

    getLastSync: function(callback) {
        this.db.transaction(
            function(tx) {
                var sql = "SELECT MAX(lastModified) as lastSync FROM employee";
                tx.executeSql(sql, this.txErrorHandler,
                    function(tx, results) {
                        var lastSync = results.rows.item(0).lastSync;
                        console.log('Last local timestamp is ' + lastSync);
                        callback(lastSync);
                    }
                );
            }
        );
    },

    sync: function(cbSuccess, cbError) {

        var self = this;
        console.log('Starting synchronization...');
        this.getLastSync(function(lastSync){
            var syncURL = window.localStorage.getItem("syncURL");
            self.getChanges(syncURL, lastSync,
                function (changes) {
                    if (changes.length > 0) {
                        self.applyChanges(changes, cbSuccess, cbError);
                    } else {
                        console.log('Nothing to synchronize');
                        cbSuccess(0);
                    }
                },
                cbError
            );
        });

    },

    getChanges: function(syncURL, modifiedSince, cbSuccess, cbError) {
        console.log("Getting server changes since  " + modifiedSince + " at " + syncURL);
        $.ajax({
            url: syncURL,
            data: {modifiedSince: modifiedSince},
            dataType:"json",
            success:function (data) {
                console.log("The server returned " + data.length + " changes that occurred after " + modifiedSince);
                cbSuccess(data);
            },
            error: function(model, response) {
                cbError("Can't get changes from the server. Make sure you the synchronization endpoint is available.");
            }
        });

    },

    applyChanges: function(employees, cbSuccess, cbError) {
        this.db.transaction(
            function(tx) {
                var l = employees.length;
                var sql =
                    "INSERT OR REPLACE INTO employee " +
                    "(id, firstName, lastName, managerId, title, department, officePhone, cellPhone, email, city, picture, twitterId, blogURL, deleted, lastModified) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
                console.log('Inserting or Updating in local database:');
                var e;
                for (var i = 0; i < l; i++) {
                    $('#count').html(i);
                    e = employees[i];
                    console.log(e.id + ' ' + e.firstName + ' ' + e.lastName + ' ' + e.title + ' ' + e.officePhone + ' ' + e.deleted + ' ' + e.lastModified);
                    var params = [e.id, e.firstName, e.lastName, e.managerId, e.title, e.department, e.officePhone, e.cellPhone, e.email, e.city, e.picture, e.twitterId, e.blogURL, e.deleted, e.lastModified];
                    tx.executeSql(sql, params);
                }
                console.log('Synchronization complete (' + l + ' items synchronized)');
                cbSuccess(l);
            },
            function(tx) {
                cbError(tx.message);
            }
        );
    },


//    dropTable: function(callback) {
//        this.db.transaction(
//            function(tx) {
//                console.log('Dropping EMPLOYEE table');
//                tx.executeSql('DROP TABLE IF EXISTS employee');
//            },
//            this.txErrorHandler,
//            function() {
//                console.log('Table employee successfully DROPPED in local SQLite database');
//                callback();
//            }
//        );
//    },
//
//    reset: function(callback) {
//        var self = this;
//        this.dropTable(function() {
//           self.createTable(function(){
//               callback();
//           });
//        });
//    },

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