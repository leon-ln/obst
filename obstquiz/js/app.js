
obstquiz.lastSync = function()
{
    var lastSync = window.localStorage.getItem("lastSync");

    console.log("Last synced: %s", lastSync);

    if(lastSync === undefined || lastSync === null)
    {
        lastSync = 0;
    }

    return lastSync;
};

obstquiz.setLastSync = function()
{
    var modified = Date.now();

    console.log("Setting last synced to: %s", modified);

    window.localStorage.setItem("lastSync", modified);
};

obstquiz.doAsyncPost = function(action,data,session,callback,error)
{
    console.log("doing async push call to: %s data=%o", obstquiz.remoteUrl + "?action="+action+"&session="+session+"&version=1", data);

    if(data.length > 0)
    {
        $.ajax({
            type: "POST",
            url: obstquiz.remoteUrl + "?action="+action+"&session="+session+"&version=1",
            async: true,
            data: {data: JSON.stringify(data) },
            success: callback,
            error: error,
            dataType: "json"
        });
    }
    else
    {
        callback();
    }
};

obstquiz.doAsync = function(action,modified,session,callback)
{
    console.log("doing async call to: %s", obstquiz.remoteUrl + "?action="+action+"&time="+modified+"&session="+session+"&version=1");

    $.ajax({
        type: "GET",
        url: obstquiz.remoteUrl + "?action="+action+"&time="+modified+"&session="+session+"&version=1",
        async: true,
        success : callback
    });
};

obstquiz.verifyConnection = function(session,callback,error)
{
    $.ajax({
        type: 'GET',
        url: obstquiz.remoteUrl + "?action=validatesession&session="+session+"&version=1",
        timeout: 1000,
        success: function(data) { callback(data); },
        error: function(XMLHttpRequest, textStatus, errorThrown) { error(XMLHttpRequest, textStatus, errorThrown);}
    });
};

obstquiz.daysSince = function(startDate)
{
    var oneDay = 1000*60*60*24;

    return Math.floor((Date.now() - startDate) / oneDay);
};

obstquiz.startDate = function(callback)
{
    var startDate = window.localStorage.getItem("quizStartDate");

    if(startDate === undefined || startDate === null)
    {
        obstquiz.doAsync("pullquizstart",0,obstquiz.currentSession(),function(data) {

            startDate = data['startdate'];
            window.localStorage.setItem("quizStartDate",startDate);
            callback(startDate);
        });
    }
    else
    {
        callback(startDate);
    }
};

obstquiz.numNewQuizzes = function(callback)
{
    var dao = new obstquiz.dao.QuizDao(obstquiz.db);

   obstquiz.startDate(function(startDate) {
       var daysSince = obstquiz.daysSince(startDate);

       var totalQuizzes = Math.floor(daysSince / 7);

       console.log("SHOULD HAVE QUIZZES: %s", totalQuizzes);

       dao.numberAvailableQuizzes(obstquiz.currentGuid(), function(currentQuizzes) {
           var newQuizzes = totalQuizzes - currentQuizzes;

           callback(newQuizzes);
       });
   });
};

obstquiz.createAvailableQuizes = function(quizIds, callback)
{
    var quizAvailables = [];

    quizIds.forEach(function(qid) {
        var qa = { quizid: qid, userguid: obstquiz.currentGuid(), dateavailable: Date.now(),  synced: 0 };

        quizAvailables.push(qa);
    });

    var dao = new obstquiz.dao.QuizDao(obstquiz.db);

    dao.insertObjects("QuizAvailable",quizAvailables,function() {
        callback();
    });
};

obstquiz.checkAndCreateNewQuizzes = function(callback)
{
    obstquiz.numNewQuizzes(function(numNewQuizzes) {

        console.log("SHOULD CREATE: %s", numNewQuizzes);

        if(numNewQuizzes > 0)
        {

            var dao = new obstquiz.dao.QuizDao(obstquiz.db);

            dao.findNewQuizIds(numNewQuizzes,obstquiz.currentGuid(), function(quizIds) {
                console.log("NEW QUIZZ IDS: %o",quizIds);
                obstquiz.createAvailableQuizes(quizIds, function() {
                    callback();
                });
            });
        }
        else
        {
            callback();
        }
    });
};

obstquiz.doSync = function(fullRefresh, callback)
{
    $.mobile.showPageLoadingMsg();

    if(fullRefresh === true)
    {
        console.log("DOING A FULL REFRESH");
    }

    obstquiz.verifyConnection(obstquiz.currentSession(), function() {
        // First do push sync so nothing we have is overwritten
        obstquiz.doPushSync(fullRefresh, function() {

            // Now do pull sync to get anything new from the server
            obstquiz.syncQuizzes(fullRefresh, function() {

                // Now check to see if we should make more quizzes available
                // These won't get pushed to the server until next time something else
                //  is pushed, but that's ok, they're not that important anymore.
                obstquiz.checkAndCreateNewQuizzes(function() {
                    $.mobile.hidePageLoadingMsg();
                    callback();
                });
            });
        });
    },
    function(XMLHttpRequest, textStatus, errorThrown) {
        if(errorThrown === "Bad Request")
        {
            // Session validation failed, forward to login page.
            $.mobile.changePage("#login");
        }
        else
        {
            // No contact with the server, continue without syncing
            console.log("IN OFFLINE MODE");
            $.mobile.hidePageLoadingMsg();
            callback();
        }
    });
};

obstquiz.doPushSync = function(fullRefresh, callback)
{
    var errorCallback = function() {
        console.log("Push sync failed, moving on");
        callback();
    };

    obstquiz.doPushSyncTable("QuizState","pushquizstate",fullRefresh,function() {
        obstquiz.doPushSyncTable("QuestionUserAnswer","pushuseranswer",fullRefresh, function() {
            obstquiz.doPushSyncTable("QuestionUserAnswerSum","pushuseranswersums",fullRefresh, function() {
                obstquiz.doPushSyncTable("QuizAvailable","pushquizavailable",fullRefresh, function() {
                    callback();
                }, errorCallback);
            }, errorCallback);
        }, errorCallback);
    }, errorCallback);
};

obstquiz.doPushSyncTable = function(tableName, action, fullRefresh, callback, error)
{
    var dao = new obstquiz.dao.QuizDao(obstquiz.db);

    dao.getUnsynced(tableName, fullRefresh, obstquiz.currentGuid(),function(quizstates) {
        obstquiz.doAsyncPost(action,quizstates,obstquiz.currentSession(),function() {
            dao.updateUnsynced(tableName, function() {
                callback();
            });
        },error);
    });
};

obstquiz.syncQuizzes = function(fullRefresh, callback)
{
    var dao = new obstquiz.dao.QuizDao(obstquiz.db);
    var modified = obstquiz.lastSync();

    if(fullRefresh === true)
    {
        modified = 0;
    }

    // First get the question options
    obstquiz.doAsync("pullquestionoptions",modified,obstquiz.currentSession(),function(questionoptions) {
        dao.insertObjects("QuestionOption",questionoptions, function() {

            // Now the images
            obstquiz.doAsync("pullquestionimages",modified,obstquiz.currentSession(),function(questionimages) {
                dao.insertObjects("QuestionImage",questionimages, function() {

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
        });
    });
};


$('#go-refresh').live('click', function(){
    obstquiz.doSync(true, function() {
        console.log("Full refresh done");
    })
});


obstquiz.currentUser = function()
{
    var userObj = JSON.parse(window.localStorage.getItem("currentUser"));
    var userModel = new obstquiz.models.CurrentUser();
    userModel.set(userObj);

    return userModel;
};

obstquiz.currentGuid = function()
{
    return obstquiz.currentUser().guid();
};

obstquiz.currentSession = function()
{
    return obstquiz.currentUser().session();
};

obstquiz.isLoggedIn = function()
{
    var userModel = obstquiz.currentUser();

    return userModel.session() !== undefined;
};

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
};

obstquiz.login=function()
{
    // Clear the current logged in person
    window.localStorage.setItem("currentUser",null);
};

$('#login-submit').live('click', function(){
    var $inputs = $('#login-form').find(':input');

    var values = {};
    $inputs.each(function() {
        values[this.name] = $(this).val();
    });

    try
    {
        obstquiz.doLogin(values["username"],values["password"]);
    }
    catch(e)
    {
        // Suppress error
    }

    if(obstquiz.isLoggedIn())
    {
        $.mobile.changePage("#quizzes");
    }
    else
    {
//        $.mobile.changePage("#login");

        $("#popupBasic").popup("open");
    }
});

obstquiz.getOptionsFromForm = function()
{
    var $inputs = $('#check-question :input');

    var checked = [];
    var text = [];
    $inputs.each(function() {
        checked.push($(this).is(':checked'));
        text.push($(this).attr('value'));
    });

    return [checked, text];
};

obstquiz.extractAnswerIds = function(answersModel)
{
    var answerIds = [];

    answersModel.each(function(am){

        answerIds.push(am.get("answerid"));
    });

    return answerIds;
};

// Save the question answers and try to push them to the server. Calls the callback
// as soon as the quizstate is safely saved in the database, too speed up rendering.
obstquiz.saveQuestionAnswer=function(quizState,userAnswers,userAnswerSum,callback)
{
    var dao = new obstquiz.dao.QuizDao(obstquiz.db);

    quizState.set("synced",0);

    dao.insertObject("QuizState",quizState.attributes, function() {

        // Quizstate is safe in the database, we can move on, while the rest of the
        // answer is saved
        callback();

        // Do the rest of the question answer saving and pushing to the server
        dao.insertObjects("QuestionUserAnswer",userAnswers, function() {
            dao.insertObject("QuestionUserAnswerSum",userAnswerSum, function() {

                obstquiz.doPushSync(false, function() {});
            });
        });
    });
};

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
    var qaContainer = $('#answer');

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

        var userAnswers = [];
        console.log("Getting last quiz state: %o", quizModel);

        quizModel.lastQuizState(function(quizState)
        {
            var curQuizState = quizState;

            if(quizState.isFinished())
            {
                curQuizState =  new obstquiz.models.QuizState({quizid: quizState.quizId(), userguid: obstquiz.currentGuid(), numquestions: quizState.numQuestions()});
            }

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

                    var userAnswer = {quizstateguid: curQuizState.quizStateGuid(), quizid: curQuizState.quizId(),
                        questionid: questionModel.questionId(), userguid: obstquiz.currentGuid(),
                        answer: index, stamp: Date.now(), synced: 0};

                    console.log("userAnswer: %s", userAnswer);
                    userAnswers.push(userAnswer);

                    selectedOptionsModel.add(new obstquiz.models.QuestionSelectedOption({correct: correct, otext: options[1][index], optionid:index}));
                }

                if(answerIds.indexOf(index) !== -1)
                {
                    selectedAnswerModel.add(new obstquiz.models.QuestionSelectedOption({correct: true, otext: options[1][index], optionid:index}));
                }
            });

            console.log("userAnswers: %o", userAnswers);

            var incScore = 0;

            var userAnswerSum;

            /* All correct answers must be selected and no wrong answers may be selected */
            if(numCorrect === answerIds.length && numSelected === answerIds.length)
            {
                console.log("CORRECT ANSWER!!!!!");
                incScore = 1;

                userAnswerSum = {quizstateguid: curQuizState.quizStateGuid(), quizid: curQuizState.quizId(),
                    questionid: questionModel.questionId(), userguid: obstquiz.currentGuid(),
                    answer: 1, stamp: Date.now(), synced: 0};
            }
            else
            {
                userAnswerSum = {quizstateguid: curQuizState.quizStateGuid(), quizid: curQuizState.quizId(),
                    questionid: questionModel.questionId(), userguid: obstquiz.currentGuid(),
                    answer: 0, stamp: Date.now(), synced: 0};
            }

            // Check if this is the last question and the quiz is now finished
            var isFinsihed = false;

            if(questionModel.cindex() === quizModel.numQuestions())
            {
                isFinsihed = true;
            }

            curQuizState.update(isFinsihed, incScore, quizModel.numQuestions());

            obstquiz.saveQuestionAnswer(curQuizState,userAnswers,userAnswerSum, function() {

                var qoCont = $('#question-answer-options-content');
                new obstquiz.views.QuestionAnswerOptions({ model: selectedOptionsModel, questionid: questionModel.questionId(), viewContainer:qoCont});

                var qaCont = $('#question-answer-answers-content');
                new obstquiz.views.QuestionAnswerOptions({ model: selectedAnswerModel, questionid: questionModel.questionId(), viewContainer:qaCont});
            });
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

            var quizzesDetailsContainer = $('#question');

            var questionView = new obstquiz.views.QuestionPage({model: question, viewContainer: quizzesDetailsContainer});
            questionView.render();

            var questionImagesContainer = $('#question-images');

            var questionImagesView = new obstquiz.views.QuestionPageImages({ model: new obstquiz.models.QuestionImages(), questionid: question.questionId(), viewContainer:questionImagesContainer});
            questionImagesView.render(function(numImages) {

                if(numImages > 0)
                {
                    var currentPage = $(ui.target);

                    // Disable the back button hide or safari devices will just go back to the home screen on hide.
                    var options = {preventSlideshow: true, backButtonHideEnabled: false, enableDrag: false};
                    var photoSwipeInstance = $("ul.gallery a", ui.target).photoSwipe(options,  currentPage.attr('id'));
                }
            });

            var questionOptionsContainer = $('#question-content-checkbox');

            var questionOptionsView = new obstquiz.views.QuestionPageOptions({ model: new obstquiz.models.QuestionOptions(), questionid: question.questionId(), viewContainer:questionOptionsContainer});

            window.localStorage.setItem("currentQuestion",JSON.stringify(question));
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
        if(quizState.isFinished())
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
};

obstquiz.renderQuizzes=function(type, match, ui, page)
{
    var dbc = new DbCreator(obstquiz.db);
    dbc.ensureDb(function() {
        if(obstquiz.isLoggedIn())
        {
            obstquiz.doSync(false, function() {
                console.log("Done syncing");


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
    console.log("Hiding page: %s", ui.nextPage[0].id);
    if(ui.nextPage[0].id !== "login")
    {
        console.log("Destroying history: %s", ui.nextPage[0].id);
        // Reset history to the main page (pressing back in browser brings up main page)
        history.replaceState(null, null, "");
    }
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