// -------------------------------------------------- The Models ---------------------------------------------------- //

directory.models.QuizState = Backbone.Model.extend({

    dao: directory.dao.QuizDao,

    currentQuestionId: function() { return this.get("currentquestion_id")} ,
    userGuid: function() { return this.get("user_guid")},
    quizId: function() { return this.get("quiz_id")},

    initialize: function() {

    },

    defaults: {
        quizstate_guid: guid(),
        currentquestion_id: 0,
        started: Date.now(),
        lastactive: Date.now(),
        finished: null,
        score: 0,
        numquestions: 0,
        synced: 0
    }
});

directory.models.Question = Backbone.Model.extend({

    dao: directory.dao.QuizDao,

    questionId: function() { return this.get("question_id")},

    initialize: function() {},

    defaults: {}
});

directory.models.Quiz = Backbone.Model.extend({

    dao: directory.dao.QuizDao,

    initialize: function() {
        this.quizState = new directory.models.QuizState({quiz_id: parseInt(this.id), user_guid: "123"});
    },

    lastQuizState: function(callback)
    {
        this.quizState.fetch({
            success: function(data)
            {
                console.log("Quiz.lastQuizState in success: quizState=%o", data);
                callback(data);
            },
            error: function(resp)
            {
                console.error("Error: Quiz.lastQuizState: %o", resp);
                callback(null);
            }
        });
    },

    currentQuestion: function(callback)
    {
        console.log("Quiz.currentQuestion: quizState=%o",this.quizState);
        this.lastQuizState(function(quizState) {
           console.log("Quiz.currentQuestion: " + quizState.currentQuestionId());

            var q = new directory.models.Question({question_id: quizState.currentQuestionId()});

            q.fetch({
                success: function(data)
                {
                    callback(data);
                },
                error: function(data)
                {
                    console.error("Error: Quiz.currentQuestion: %o", resp);
                    callback(null);
                }
            })
        });
    }

});

// The QuizCollection Model
directory.models.Quizzes = Backbone.Collection.extend({

    dao: directory.dao.QuizDao,

    model: directory.models.Quiz,

    findByAvailable: function(callback) {
        var employeeDAO = new directory.dao.QuizDao(directory.db),
            self = this;
        employeeDAO.findByAvailable(function(data) {
            console.log("Quizzes findByAvailable: %o", data);
            self.reset(data);
            callback();
        });
    }

});
