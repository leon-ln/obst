


$(document).bind("mobileinit", function () {
    console.log('mobileinit');

    $.mobile.page.prototype.options.contentTheme = "c";
    $.mobile.page.prototype.options.headerTheme = "b";
    $.mobile.page.prototype.options.footerTheme = "b";

    $.extend(  $.mobile , {
        defaultPageTransition: "slide"

    });

//    obstquiz.db = window.openDatabase("ObstquizDb", "1.0", "Obstquiz Database", 200000);
//
//    var dbc = new DbCreator(obstquiz.db);
//    dbc.createDb();
//
//    var employeeDAO = new obstquiz.dao.QuizDao(obstquiz.db);
//    employeeDAO.initialize(function() {
////        obstquiz.utils.templateLoader.load(['quizzes-page', 'report-page', 'question-page', 'quiz-list-item', 'sync-page'],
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