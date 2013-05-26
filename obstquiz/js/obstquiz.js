/**
 * User: Leon
 * Date: 2013-05-26
 * Time: 01:02
 */
// Creating the application namespace
var directory = {
    models: {},
    views: {},
    utils: {},
    dao: {}
};

directory.db = window.openDatabase("ObstquizDb", "1.0", "Obstquiz Database", 5*1024*1024);