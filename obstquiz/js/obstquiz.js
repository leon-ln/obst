/**
 * User: Leon
 * Date: 2013-05-26
 * Time: 01:02
 */
// Creating the application namespace
var obstquiz = {
    models: {},
    views: {},
    utils: {},
    dao: {}
};

obstquiz.db = window.openDatabase("ObstquizDb", "1.0", "Obstquiz Database", 5*1024*1024);
obstquiz.remoteUrl = "http://obstquiz.2ldev.com/k/obstquiz2/obstquiz.ap";