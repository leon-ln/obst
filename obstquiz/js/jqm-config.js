


$(document).bind("mobileinit", function () {
    console.log('mobileinit');

    $.extend(  $.mobile , {
        defaultPageTransition: "slide"
    });

//    directory.db = window.openDatabase("ObstquizDb", "1.0", "Obstquiz Database", 200000);
//
//    var dbc = new DbCreator(directory.db);
//    dbc.createDb();
//
//    var employeeDAO = new directory.dao.QuizDao(directory.db);
//    employeeDAO.initialize(function() {
////        directory.utils.templateLoader.load(['quizzes-page', 'report-page', 'question-page', 'quiz-list-item', 'sync-page'],
////            function() {});
//    });
////    $.mobile.ajaxEnabled = false;
////    $.mobile.linkBindingEnabled = false;
////    $.mobile.hashListeningEnabled = false;
////    $.mobile.pushStateEnabled = false;
//
//    // Remove page from DOM when it's being replaced
//    $('div[data-role="page"]').live('pagehide', function (event, ui) {
//        $(event.currentTarget).remove();
//    });
});