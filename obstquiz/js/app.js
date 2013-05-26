directory.renderDetail=function(type, match, ui, page)
{
    console.log("renderQuestion: %o", directory.getId(match));
    var quiz = new directory.models.Quiz({id: 1}),
        self = this;
    quiz.fetch({
        success: function(data)
        {
            quiz.currentQuestion(function(question) {


                var activitiesDetailsContainer = $('#activity-details').find(":jqmData(role='content')");
                var activityId = $('#activity-details').jqmData('activityId');

                console.log("activityId: %s", activityId);

                activityDetailsView = new directory.views.QuestionPage({model: question, viewContainer: activitiesDetailsContainer});
                activityDetailsView.render();
            });
        }
    });
};

directory.getId = function(match)
{
    if(match && match.length > 0)
    {
        var params = directory.router.getParams(match[1]);
        return params.id;
    }

    return null;
}

directory.renderQuizzes=function(type, match, ui, page)
{
    var dbc = new DbCreator(directory.db);
    dbc.ensureDb(function() {
        var activitiesListContainer = $('#activities').find(":jqmData(role='content')");
        var activitiesListView = new directory.views.QuizListView({model: new directory.models.Quizzes(), viewContainer: activitiesListContainer});
    });
};

directory.renderPage = function (type, match, ui) {
    console.log('render Page - ' + type, 'match: ' + match);
};

directory.router=new $.mobile.Router({
    "#activities": {
        handler: directory.renderQuizzes, events: "s"
    },
    "#activity-details([?].*)?": {
        handler: directory.renderDetail, events: "bs"
    },
    ".": {
        handler: directory.renderPage, events: "bc"
    }
});