// -------------------------------------------------- The Models ---------------------------------------------------- //

obstquiz.models.QuizState = Backbone.Model.extend({

    dao: obstquiz.dao.QuizDao,

    quizStateGuid: function() { return this.get("quizstateguid"); },
    currentQuestionId: function() { return this.get("currentquestionid")} ,
    userGuid: function() { return this.get("userguid")},
    quizId: function() { return this.get("quizid")},
    numQuestions: function() { return this.get("numquestions")} ,
    isFinished: function() { return this.get("finished") !== 0; },

    initialize: function() {
        this.set("quizstateguid", guid());
        this.set("started", Date.now());
        this.set("lastactive", Date.now());
    },

    update: function(isFinished, incScore, numQuestions)
    {
        if(isFinished)
        {
            this.set("finished", Date.now());
        }

        this.set("lastactive", Date.now());
        this.set("score", this.get("score")+incScore);
        this.set("numquestions", numQuestions);
        this.set("currentquestionid", this.get("currentquestionid")+1);
    },

    defaults: {
        quizstateguid: null,
        currentquestionid: 1,
        started: 0,
        lastactive: 0,
        finished: 0,
        score: 0,
        numquestions: 0,
        synced: 0
    }
});

obstquiz.models.Question = Backbone.Model.extend({

    dao: obstquiz.dao.QuizDao,

    questionId: function() { return this.get("questionid"); },
    quizId: function() { return this.get("quizid"); },
    cindex: function () { return this.get("cindex"); },

    initialize: function() {},

    defaults: {}
});

obstquiz.models.QuestionSelectedOption = Backbone.Model.extend({

    dao: obstquiz.dao.QuizDao,

    initialize: function() {
        if(this.get("correct") === true)
        {
            this.set({img: "greencheck.png"});
        }
        else
        {
            this.set({img: "redcross.png"});
        }
    },

    defaults: {
        correct: false,
        optionid: 0,
        otext: "Noxin",
        img: "greencheck.png"
    }
});

obstquiz.models.QuestionSelectedOptions =  Backbone.Collection.extend({

    dao: obstquiz.dao.QuizDao,

    model: obstquiz.models.QuestionOption,

    initialize: function() {},

    defaults: {}
});

obstquiz.models.QuestionAnswer = Backbone.Model.extend({

    dao: obstquiz.dao.QuizDao,

    initialize: function() {},

    defaults: {}
});

obstquiz.models.QuestionAnswers =  Backbone.Collection.extend({

    dao: obstquiz.dao.QuizDao,

    model: obstquiz.models.QuestionAnswer,

    initialize: function() {},

    defaults: {},

    findAnswersByQuestion: function(questionId, callback)
    {
        var dao = new obstquiz.dao.QuizDao(obstquiz.db);
        var self = this;

        dao.findAnswersByQuestion(questionId,function(data) {
            self.reset(data);
            callback();
        });
    }
});

obstquiz.models.QuestionImage = Backbone.Model.extend({

    dao: obstquiz.dao.QuizDao,

    initialize: function() {},

    defaults: {}
});

obstquiz.models.QuestionImages =  Backbone.Collection.extend({

    dao: obstquiz.dao.QuizDao,

    model: obstquiz.models.QuestionImage,

    initialize: function() {},

    defaults: {},

    findImagesByQuestion: function(questionId, callback)
    {
        var dao = new obstquiz.dao.QuizDao(obstquiz.db);
        var self = this;

        dao.findImagesByQuestion(questionId,function(data) {
            self.reset(data);
            callback(data.length);
        });
    }
});

obstquiz.models.QuestionOption = Backbone.Model.extend({

    dao: obstquiz.dao.QuizDao,

    initialize: function() {},

    defaults: {}
});

obstquiz.models.QuestionOptions =  Backbone.Collection.extend({

    dao: obstquiz.dao.QuizDao,

    model: obstquiz.models.QuestionOption,

    initialize: function() {},

    defaults: {},

    findOptionsByQuestion: function(questionId, callback)
    {
        var dao = new obstquiz.dao.QuizDao(obstquiz.db);
        var self = this;

        dao.findOptionsByQuestion(questionId,function(data) {
            self.reset(data);
            callback();
        });
    }
});

obstquiz.models.CurrentUser = Backbone.Model.extend({

    dao: obstquiz.dao.QuizDao,

    guid: function() { return this.get("userguid"); },
    session: function() { return this.get("session"); },

    initialize: function() {}
});

obstquiz.models.Quiz = Backbone.Model.extend({

    dao: obstquiz.dao.QuizDao,
    slef: this,

    defaults: {
        icon: "arrow-r",
        score: 0,
        finished: 0
    },

    numQuestions: function() { return this.get("numquestions")} ,

    initialize: function() {

        if(this.get("score") === null)
        {
            this.set("score", 0);
        }

        if(this.get("finished") > 0)
        {
            this.set("icon","custom");
        }
    },

    lastQuizState: function(callback)
    {
        var quizState = new obstquiz.models.QuizState({quizid: parseInt(this.id), userguid: obstquiz.currentGuid(), numquestions: this.numQuestions()});

        quizState.fetch({
            success: function(data)
            {
                console.log("Quiz.lastQuizState in success: quizState=%s", quizState.get('started'));
                callback(quizState);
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

            var curQuizState = quizState;

            console.log("Quiz.lastQuizState in success: %s > %s", quizState.currentQuestionId(), quizState.numQuestions());
            if(quizState.isFinished())
            {
                console.log("Quiz.lastQuizState in success: %s > %s", curQuizState.currentQuestionId(), curQuizState.numQuestions());
                curQuizState =  new obstquiz.models.QuizState({quizid: quizState.quizId(), userguid: obstquiz.currentGuid(), numquestions: quizState.numQuestions()});
            }
            console.log("Quiz.lastQuizState in success: %s > %s", curQuizState.currentQuestionId(), curQuizState.numQuestions());

            var q = new obstquiz.models.Question({quizid: curQuizState.quizId(), cindex: curQuizState.currentQuestionId()});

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
obstquiz.models.Quizzes = Backbone.Collection.extend({

    dao: obstquiz.dao.QuizDao,

    model: obstquiz.models.Quiz,

    findByAvailable: function(userguid, callback) {
        var employeeDAO = new obstquiz.dao.QuizDao(obstquiz.db),
            self = this;
        employeeDAO.findByAvailable(userguid, function(data) {
            console.log("Quizzes findByAvailable: %o", data);
            self.reset(data);
            callback();
        });
    }

});
