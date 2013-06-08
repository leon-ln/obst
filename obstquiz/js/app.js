
obstquiz.getOptionsFromForm = function()
{
    var $inputs = $('#check-question :input');

    var checked = new Array();
    var text = new Array();
    $inputs.each(function() {
        checked.push($(this).is(':checked'));
        text.push($(this).attr('value'));
    });

    return [checked, text];
}

obstquiz.lastSync = function()
{
    var lastSync = window.localStorage.getItem("lastSync");

    console.log("Last synced: %s", lastSync);

    if(lastSync === undefined || lastSync === null)
    {
        lastSync = 0;
    }

    return lastSync;
}

obstquiz.setLastSync = function()
{
    var modified = Date.now();

    console.log("Setting last synced to: %s", modified);

    window.localStorage.setItem("lastSync", modified);
}

obstquiz.doAsync = function(action,modified,session,callback)
{
    console.log("doing async call to: %s", obstquiz.remoteUrl + "?action="+action+"&time="+modified+"&session="+session+"&version=1");

    $.ajax({
        type: "GET",
        url: obstquiz.remoteUrl + "?action="+action+"&time="+modified+"&session="+session+"&version=1",
        async: true,
        success : callback
    });
}

obstquiz.syncQuizzes = function(callback)
{
    var dao = new obstquiz.dao.QuizDao(obstquiz.db);
    var modified = obstquiz.lastSync();

    // First get the question options
    obstquiz.doAsync("pullquestionoptions",modified,obstquiz.currentSession(),function(questionoptions) {
        dao.insertObjects("QuestionOption",questionoptions, function() {

            // Now the questions answers
            obstquiz.doAsync("pullquestionanswers",modified,obstquiz.currentSession(), function(questionanswers) {
                dao.insertObjects("QuestionAnswer",questionanswers, function() {

                    // Now the questions
                    obstquiz.doAsync("pullquestions",modified,obstquiz.currentSession(), function(questions) {
                        dao.insertObjects("Question",questions, function() {

                            // Now the quiz states
                            obstquiz.doAsync("pullquizstate",modified,obstquiz.currentSession(), function(quizstates) {
                                dao.insertObjects("QuizState",quizstates, function() {

                                    // Now the available quizzes
                                    obstquiz.doAsync("pullquizavailable",modified,obstquiz.currentSession(), function(quizavailables) {
                                        dao.insertObjects("QuizAvailable",quizavailables, function() {

                                            // Finally the quizzes
                                            obstquiz.doAsync("pullquizes",modified,obstquiz.currentSession(), function(quizzes) {
                                                dao.insertObjects("Quiz",quizzes, function() {
                                                    obstquiz.setLastSync();
                                                    callback();
                                                });
                                            });
                                        });
                                    });
                                });
                            });
                        });
                    });
                });
            });
        });
    });
}

obstquiz.extractAnswerIds = function(answersModel)
{
    var answerIds = new Array();

    answersModel.each(function(am){

        answerIds.push(am.get("answerid"));
    });

    return answerIds;
}

obstquiz.currentUser = function()
{
    var userObj = JSON.parse(window.localStorage.getItem("currentUser"));
    var userModel = new obstquiz.models.CurrentUser();
    userModel.set(userObj);

    return userModel;
}

obstquiz.currentGuid = function()
{
    return obstquiz.currentUser().guid();
}

obstquiz.currentSession = function()
{
    return obstquiz.currentUser().session();
}

obstquiz.isLoggedIn = function()
{
    var userModel = obstquiz.currentUser();

    if(userModel.session() !== undefined)
    {
        return true;
    }
    else
    {
        return false;
    }
}

obstquiz.doLogin = function(username,password)
{
    console.log("Logging in using username=%s, password=%s", username, password);

    var userObj = JSON.parse($.ajax({
        type: "GET",
        url: obstquiz.remoteUrl + "?action=login&username="+username+"&password="+password,
        async: false
    }).responseText);

    console.log("Login response %s", userObj);

    var userModel = new obstquiz.models.CurrentUser();
    userModel.set(userObj);

    window.localStorage.setItem("currentUser",JSON.stringify(userModel));
}

obstquiz.login=function(type, match, ui, page, e)
{
    // Clear the current logged in person
    window.localStorage.setItem("currentUser",null);
};

$('#login-submit').live('click', function(){
    var $inputs = $('#login-form :input');

    // not sure if you wanted this, but I thought I'd add it.
    // get an associative array of just the values.
    var values = {};
    $inputs.each(function() {
        values[this.name] = $(this).val();
    });

    obstquiz.doLogin(values["username"],values["password"]);

    if(obstquiz.isLoggedIn())
    {
        $.mobile.changePage("#quizzes");
    }
    else
    {
        $.mobile.changePage("#login");
    }
});

obstquiz.renderQuestionAnswer=function(type, match, ui, page)
{
    console.log("renderQuestionAnswer: %o", obstquiz.getId(match));

    /* Get the stored current question */
    var questionObj = JSON.parse(window.localStorage.getItem("currentQuestion"));
    var questionModel = new obstquiz.models.Question();
    questionModel.set(questionObj);

    var quizObj = JSON.parse(window.localStorage.getItem("currentQuiz"));
    var quizModel = new obstquiz.models.Quiz();
    quizModel.set(quizObj);

    /* Render the explanation (and thus copying in the fileds used for answers */
    var qaContainer = $('#answer').find(":jqmData(role='content')");

    var questionView = new obstquiz.views.QuestionAnswer({model: questionModel, viewContainer: qaContainer});
    questionView.render();

    /* Find the answers for the question */
    var answerOptionsModel = new obstquiz.models.QuestionAnswers();

    answerOptionsModel.findAnswersByQuestion(questionModel.questionId(), function() {

        var options = obstquiz.getOptionsFromForm();
        var selectedOptionsModel = new obstquiz.models.QuestionSelectedOptions();
        var selectedAnswerModel = new obstquiz.models.QuestionSelectedOptions();

        var answerIds = obstquiz.extractAnswerIds(answerOptionsModel);
        var numCorrect = 0;
        var numSelected = 0;

        /* Find which options the user has selected, and which are the correct ones */
        options[0].forEach(function(opt, index) {

            if(opt == true)
            {
                numSelected += 1;
                var correct = false;

                if(answerIds.indexOf(index) !== -1)
                {
                    correct = true;
                    numCorrect += 1;
                }

                selectedOptionsModel.add(new obstquiz.models.QuestionSelectedOption({correct: correct, otext: options[1][index], optionid:index}));
            }

            if(answerIds.indexOf(index) !== -1)
            {
                selectedAnswerModel.add(new obstquiz.models.QuestionSelectedOption({correct: true, otext: options[1][index], optionid:index}));
            }


        });

        console.log("Getting last quiz state: %o", quizModel);

        quizModel.lastQuizState(function(quizState)
        {
            var curQuizState = quizState;

            if(quizState.currentQuestionId() > quizState.numQuestions())
            {
                curQuizState =  new obstquiz.models.QuizState({quizid: quizState.quizId(), userguid: obstquiz.currentGuid(), numquestions: quizState.numQuestions()});
            }

            var incScore = 0;

            /* All correct answers must be selected and no wrong answers may be selected */
            if(numCorrect === answerIds.length && numSelected === answerIds.length)
            {
                console.log("CORRECT ANSWER!!!!!");
                incScore = 1;
            }

            console.log("Quizstate before update: %s", quizState.get("started"));

            curQuizState.update(true, incScore, quizModel.numQuestions());

            console.log("Quizstate before save: %s", quizState.get("started"));

            curQuizState.save(null, {
                success:function(model, response) {
                    console.log('Successfully saved!');
                },
                error: function(model, error) {
                    console.log(model.toJSON());
                    console.log('error.responseText');
                }});

            console.log("Quizstate after update: %s", curQuizState.get("started"));

            var qoCont = $('#question-answer-options-content');
            var questionOptionsView = new obstquiz.views.QuestionAnswerOptions({ model: selectedOptionsModel, questionid: questionModel.questionId(), viewContainer:qoCont});

            var qaCont = $('#question-answer-answers-content');
            var questionOptionsView = new obstquiz.views.QuestionAnswerOptions({ model: selectedAnswerModel, questionid: questionModel.questionId(), viewContainer:qaCont});

        });
    });
};

obstquiz.renderQuestion=function(type, match, ui, page)
{
    console.log("renderQuestion: event=%s", type);

    if(type === "pagebeforeshow")
    {
        var quizObj = JSON.parse(window.localStorage.getItem("currentQuiz"));
        var quizModel = new obstquiz.models.Quiz();
        quizModel.set(quizObj);

        quizModel.currentQuestion(function(question) {

            var quizzesDetailsContainer = $('#question').find(":jqmData(role='content')");

            var questionView = new obstquiz.views.QuestionPage({model: question, viewContainer: quizzesDetailsContainer});
            questionView.render();

            var questionOptionsContainer = $('#question-content-checkbox');

            var questionOptionsView = new obstquiz.views.QuestionPageOptions({ model: new obstquiz.models.QuestionOptions(), questionid: question.questionId(), viewContainer:questionOptionsContainer});

            window.localStorage.setItem("currentQuestion",JSON.stringify(question));

            var currentPage = $(ui.target);

            // Disable the backbunton hide or safari devices will just go back to the home screen on hide.
            var options = {preventSlideshow: true, backButtonHideEnabled: false, enableDrag: false};
            var photoSwipeInstance = $("ul.gallery a", ui.target).photoSwipe(options,  currentPage.attr('id'));
        });
    }
    else if(type === "pagehide")
    {
        console.log("renderQuestion: in pagehide event=%s", type);
        var currentPage = $(e.target);
        var photoSwipeInstance = PhotoSwipe.getInstance(currentPage.attr('id'));

        if (typeof photoSwipeInstance != "undefined" && photoSwipeInstance != null) {
            PhotoSwipe.detatch(photoSwipeInstance);
        }
    }

};

obstquiz.startQuiz=function(type, match, ui, page, e)
{
    // Prevent the translation to happen
    e.preventDefault();

    // Load the selected quiz and save it to local storage, then redirect to the question page
    console.log("startQuiz: %o", obstquiz.getId(match));
    var quiz = new obstquiz.models.Quiz({id: obstquiz.getId(match)}),
        self = this;
    quiz.fetch({
        success: function(quizModel)
        {
            window.localStorage.setItem("currentQuiz",JSON.stringify(quizModel));

            // Apparently you should not use this to re-route, but it seems to work
            // and nothing else I did did work.
            $.mobile.changePage("#question");
        }
    });
};

obstquiz.checkEnd=function(type, match, ui, page, e)
{
    // Prevent the translation to happen
    e.preventDefault();

    var quizObj = JSON.parse(window.localStorage.getItem("currentQuiz"));
    var quizModel = new obstquiz.models.Quiz();
    quizModel.set(quizObj);

    quizModel.lastQuizState(function (quizState) {
        console.log("CheckEnd: %s > %s", quizState.currentQuestionId(), quizModel.numQuestions());
        if(quizState.currentQuestionId() > quizModel.numQuestions())
        {
            $.mobile.changePage("#report");
        }
        else
        {
            $.mobile.changePage("#question");
        }
    });
};

obstquiz.report=function(type, match, ui, page, e)
{
    var quizObj = JSON.parse(window.localStorage.getItem("currentQuiz"));
    var quizModel = new obstquiz.models.Quiz();
    quizModel.set(quizObj);

    quizModel.lastQuizState(function (quizState) {
        var reportContainer = $('#report').find(":jqmData(role='content')");

        var reportView = new obstquiz.views.ReportPage({model: quizState, viewContainer: reportContainer});
        reportView.render();
    });
};

obstquiz.getId = function(match)
{
    console.log("Router.getId: %o", match);

    if(match && match.length > 0)
    {
        var params = obstquiz.router.getParams(match[1]);

        if(params)
        {
            return params.id;
        }
    }

    return null;
}

obstquiz.renderQuizzes=function(type, match, ui, page)
{
    var dbc = new DbCreator(obstquiz.db);
    dbc.ensureDb(function() {

        if(obstquiz.isLoggedIn())
        {
            $.mobile.showPageLoadingMsg();
            obstquiz.syncQuizzes(function() {
                console.log("Done syncing questions!");
                $.mobile.hidePageLoadingMsg();

                var quizzesListContainer = $('#quizzes').find(":jqmData(role='content')");
                var quizzesListView = new obstquiz.views.QuizListView({model: new obstquiz.models.Quizzes(), viewContainer: quizzesListContainer});
            });
        }
        else
        {
            $.mobile.changePage("#login");
        }
    });
};

obstquiz.renderPage = function (type, match, ui) {
    console.log('render Page - ' + type, 'match: ' + match);
};


$('div').live('pagehide', function(event, ui)
{
    console.log("Destroying history: %s", ui.nextPage[0].id);
    // Reset history to the main page (pressing back in browser brings up main page)
    history.replaceState(null, null, "");
});

obstquiz.psGallery = function (type, match, ui) {
    var
        currentPage = $(ui.target),
        options = {},
        photoSwipeInstance = $("ul.gallery a", ui.target).photoSwipe(options,  currentPage.attr('id'));

    return true;
};

obstquiz.router=new $.mobile.Router({
    "#quizzes": {
        handler: obstquiz.renderQuizzes, events: "s"
    },
    "#answer([?].*)?": {
        handler: obstquiz.renderQuestionAnswer, events: "bs"
    },
    "#startquiz([?].*)?": {
        handler: obstquiz.startQuiz, events: "bC"
    },
    "#checkend": {
        handler: obstquiz.checkEnd, events: "bC"
    },
    "#report": {
        handler: obstquiz.report, events: "bC"
    },
    "#login": {
        handler: obstquiz.login, events: "bs"
    },
    "#question": {
        handler: obstquiz.renderQuestion, events: "bs"
    },
    "#gallery": {
        handler: obstquiz.psGallery, events: "bs"
    },
    ".": {
        handler: obstquiz.renderPage, events: "bc"
    }
});

//(function(window, $, PhotoSwipe){
//
//    $(document).ready(function(){
//
//        $('div.gallery-page')
//            .live('pageshow', function(e){
//
//                var
//                    currentPage = $(e.target),
//                    options = {},
//                    photoSwipeInstance = $("ul.gallery a", e.target).photoSwipe(options,  currentPage.attr('id'));
//
//                return true;
//
//            })
//
//            .live('pagehide', function(e){
//
//                var
//                    currentPage = $(e.target),
//                    photoSwipeInstance = PhotoSwipe.getInstance(currentPage.attr('id'));
//
//                if (typeof photoSwipeInstance != "undefined" && photoSwipeInstance != null) {
//                    PhotoSwipe.detatch(photoSwipeInstance);
//                }
//
//                return true;
//
//            });
//
//    });
//
//}(window, window.jQuery, window.Code.PhotoSwipe));

//$('#check-question-submit').live('click', function(){
//    var $inputs = $('#check-question :input');
//
//    // not sure if you wanted this, but I thought I'd add it.
//    // get an associative array of just the values.
//    var values = {};
//    $inputs.each(function() {
//        values[this.name] = $(this).is(':checked');
//    });
//
//    console.log("Bonzzzaiiii: %o",values);
//    console.log("Bonzzzaiiii: %o",JSON.parse(window.localStorage.getItem("currentQuestion")));
//
//    obstquiz.renderQuestionAnswer();
//
//});