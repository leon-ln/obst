//
//  LLSqlHandler.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-11.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLSqlHandler.h"
#import "LLQuestion.h"
#import "LLQuiz.h"
#import "LLUtil.h"
#import "LLCurrentUser.h"
#import "LLCommunicationHandler.h"
#import "LLQuizState.h"
#import "LLQuizAvailable.h"
#import "LLDbQuestion.h"
#import "LLDbQuestionAnswer.h"
#import "LLDbQuestionOption.h"
#import "LLDbQuestionUserAnswerSum.h"
#import "LLDbQuiz.h"

@implementation LLSqlHandler

//-(void)fixQuizTable
//{
//    sqlite3_stmt *stmt=nil;
//    
//    //insert
//    NSString *sql = @"INSERT OR REPLACE INTO Quiz select quiz_id from Question";
//    
//    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
//    {
//        if (sqlite3_step(stmt) == SQLITE_DONE)
//        {
//            // Weee success
//        }
//        else {
//            NSLog(@"could not insert: %s\n", sqlite3_errmsg(database));
//        }
//    }
//    else {
//        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
//    }
//    
//    sqlite3_finalize(stmt);
//}

-(void)saveStartdate:(int64_t)startdate
{
    sqlite3_stmt *stmt=nil;
    
    //insert
    NSString *sql = @"INSERT OR REPLACE INTO QuizStart(forceone, startdate) VALUES(1,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int64(stmt, 1, startdate);
        
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"could not insert buildnum: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}

-(int64_t)getStartdate
{
	int64_t startdate = -1;
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select startdate from QuizStart";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        if(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            startdate = sqlite3_column_int64(compiledStatement, 0);
        }
        else {
            NSLog(@"could not getStartdate: %s\n", sqlite3_errmsg(database));
        }
    }
    else
    {
        NSLog(@"Database error when getStartdate: %s", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(compiledStatement);
    
    return startdate;
}

-(void)saveQuizs:(NSArray*)quizs
{
    for(LLDbQuiz *ua in quizs)
    {
        [self saveQuiz:ua];
    }
}

-(void)saveQuiz:(LLDbQuiz*)q
{
    sqlite3_stmt *stmt=nil;
    
    //insert
    NSString *sql = @"INSERT OR REPLACE INTO Quiz(quiz_id,cindex) VALUES(?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(stmt, 1, q.quizId);
        sqlite3_bind_int(stmt, 2, q.cindex);
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"could not insert saveQuestion: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}


-(void)saveQuestionOptions:(NSArray*)qas
{
    for(LLDbQuestionOption *ua in qas)
    {
        [self saveQuestionOption:ua];
    }
}

-(void)saveQuestionOption:(LLDbQuestionOption*)q
{
    sqlite3_stmt *stmt=nil;
    
    //insert
    NSString *sql = @"INSERT OR REPLACE INTO QuestionOption(question_id, option_id, otext) VALUES(?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(stmt, 1, q.questionId);
        sqlite3_bind_int(stmt, 2, q.optionId);
        sqlite3_bind_text(stmt, 3, [q.otext UTF8String], -1, SQLITE_TRANSIENT);
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"could not insert saveQuestionOption: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}

-(void)saveQuestionAnswers:(NSArray*)qas
{
    for(LLDbQuestionAnswer *ua in qas)
    {
        [self saveQuestionAnswer:ua];
    }
}

-(void)saveQuestionAnswer:(LLDbQuestionAnswer*)q
{
    sqlite3_stmt *stmt=nil;
    
    //insert
    NSString *sql = @"INSERT OR REPLACE INTO QuestionAnswer(question_id, answer_id) VALUES(?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(stmt, 1, q.questionId);
        sqlite3_bind_int(stmt, 2, q.answerId);
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"could not insert saveQuestionAnswer: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}

-(void)saveQuestions:(NSArray*)questions
{
    for(LLDbQuestion *ua in questions)
    {
        [self saveQuestion:ua];
    }
}

-(void)saveQuestion:(LLDbQuestion*)q
{
    sqlite3_stmt *stmt=nil;
    
    //insert
    NSString *sql = @"INSERT OR REPLACE INTO Question(question_id, quiz_id, qtext, explanation, cindex, html) VALUES(?,?,?,?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(stmt, 1, q.questionId);
        sqlite3_bind_int(stmt, 2, q.quizId);
        sqlite3_bind_text(stmt, 3, [q.qtext UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_text(stmt, 4, [q.explanation UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int64(stmt, 5, q.cindex);
        sqlite3_bind_int(stmt, 6, q.html);
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"could not insert saveQuestion: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}

-(int)getMaxQuestionId
{
	int questionId = -1;
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select max(question_id) from Question";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        if(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            questionId= sqlite3_column_int(compiledStatement, 0);
        }
        else {
            NSLog(@"could not getMaxQuestionId: %s\n", sqlite3_errmsg(database));
        }
    }
    else
    {
        NSLog(@"Database error when getMaxQuestionId: %s", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(compiledStatement);
    
    return questionId;
}

/**
 * Gets the next quiz id
 */
-(int)getNextQuizId:(NSString*)userGuid
{
	int quizId = -1;
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select quiz_id from Quiz where quiz_id not in (select quiz_id from QuizAvailable where user_guid = ?) order by cindex limit 1";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_text(compiledStatement, 1, [userGuid UTF8String], -1, SQLITE_TRANSIENT);
        
        if(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            quizId= sqlite3_column_int(compiledStatement, 0);
        }
        else {
            NSLog(@"could not getNextQuizId: %s\n", sqlite3_errmsg(database));
        }
    }
    else
    {
        NSLog(@"Database error when getNextQuizId: %s", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(compiledStatement);
    
    return quizId;
}

///**
// * Gets a random quiz id, first prefares to pcik ids that have not been used before, if not possible picks on of those instead
// */
//-(int)getRandomQuizId:(NSString*)userGuid
//{
//	int quizId = -1;
//    
//    // Setup the SQL Statement and compile it for faster access
//    const char *sqlStatement = "select quiz_id from Quiz where quiz_id not in (select quiz_id from QuizAvailable where user_guid = ?) order by random() limit 1";
//    
//    sqlite3_stmt *compiledStatement;
//    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
//    {
//        sqlite3_bind_text(compiledStatement, 1, [userGuid UTF8String], -1, SQLITE_TRANSIENT);
//        
//        if(sqlite3_step(compiledStatement) == SQLITE_ROW)
//        {
//            quizId= sqlite3_column_int(compiledStatement, 0);
//        }
//    }
//    else
//    {
//        NSLog(@"Database error when getAvailableQuizzesForUserGuid: %s", sqlite3_errmsg(database));
//    }
//    
//    sqlite3_finalize(compiledStatement);
//    
//    return quizId;
//}

-(void)saveQuizAvailable:(LLQuizAvailable*)quiz
{
    sqlite3_stmt *stmt=nil;
    
    NSString *sql = @"INSERT OR REPLACE INTO QuizAvailable(quiz_id, user_guid, dateavailable,synced) VALUES(?,?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(stmt, 1, quiz.quizId);
        sqlite3_bind_text(stmt, 2, [quiz.userGuid UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int64(stmt, 3, quiz.dateavailable);
        sqlite3_bind_int(stmt, 4, 0);
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"could not insert saveQuizAvailable: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);

}

-(NSMutableArray*)getAvailableQuizzesForUserGuid:(NSString*)userGuid
{
	NSMutableArray *quizzes = [[NSMutableArray alloc] init];
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select quiz_id, user_guid, dateavailable, synced from QuizAvailable where user_guid = ? order by dateavailable desc";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_text(compiledStatement, 1, [userGuid UTF8String], -1, SQLITE_TRANSIENT);
        
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            unsigned int quizId = sqlite3_column_int(compiledStatement, 0);
            NSString* userGuid = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 1)];
            int64_t dateavailable = sqlite3_column_int64(compiledStatement, 2);
            int synced = sqlite3_column_int64(compiledStatement, 3);
            
            LLQuizAvailable *curr = [[LLQuizAvailable alloc] initWithQuizId:quizId userGuid:userGuid dateavailable:dateavailable synced:synced];
            
            [quizzes addObject:curr];
        }
    }
    else
    {
        NSLog(@"Database error when getAvailableQuizzesForUserGuid: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return quizzes;
}

-(NSMutableArray*)getUnsyncedAvailableQuizzes
{
	NSMutableArray *quizzes = [[NSMutableArray alloc] init];
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select quiz_id, user_guid, dateavailable, synced from QuizAvailable where synced = 0";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            unsigned int quizId = sqlite3_column_int(compiledStatement, 0);
            NSString* userGuid = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 1)];
            int64_t dateavailable = sqlite3_column_int64(compiledStatement, 2);
            int synced = sqlite3_column_int64(compiledStatement, 3);
            
            LLQuizAvailable *curr = [[LLQuizAvailable alloc] initWithQuizId:quizId userGuid:userGuid dateavailable:dateavailable synced:synced];
            
            [quizzes addObject:curr];
        }
    }
    else
    {
        NSLog(@"Database error when getUnsyncedAvailableQuizzes: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return quizzes;
}

-(void)saveQuizState:(LLQuizState*)state
{
    sqlite3_stmt *stmt=nil;
    
    NSString *sql = @"INSERT OR REPLACE INTO QuizState(quiz_id, user_guid, currentquestion_id, started, lastactive, finished, score, numquestions, synced, quizstate_guid) VALUES(?,?,?,?,?,?,?,?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(stmt, 1, state.quizId);
        sqlite3_bind_text(stmt, 2, [state.userGuid UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int(stmt, 3, state.currentQuestionId);
        sqlite3_bind_int64(stmt, 4, state.started);
        sqlite3_bind_int64(stmt, 5, state.lastacive);
        sqlite3_bind_int64(stmt, 6, state.finished);
        sqlite3_bind_int(stmt, 7, state.score);
        sqlite3_bind_int(stmt, 8, state.numQuestions);
        sqlite3_bind_int(stmt, 9, state.synced);
        sqlite3_bind_text(stmt, 10, [state.stateGuid UTF8String], -1, SQLITE_TRANSIENT);
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"could not insert saveQuizState: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}

-(LLQuizState*)getLatestQuizStateForQuizId:(int)quizId userGuid:(NSString*)userGuid
{
    // Init the animals Array
	LLQuizState *curr = nil;
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select quiz_id, user_guid, currentquestion_id, started, lastactive, finished, score, numquestions, synced, quizstate_guid from QuizState where quiz_id = ? and user_guid = ? and started = (select max(started) from QuizState where quiz_id = ? and user_guid = ?)";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(compiledStatement, 1, quizId);
        sqlite3_bind_text(compiledStatement, 2, [userGuid UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int(compiledStatement, 3, quizId);
        sqlite3_bind_text(compiledStatement, 4, [userGuid UTF8String], -1, SQLITE_TRANSIENT);
        
        // Loop through the results and add them to the feeds array
        if(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            unsigned int quizId= sqlite3_column_int(compiledStatement, 0);
            NSString* userGuid = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 1)];
            unsigned int currentQuestionId= sqlite3_column_int(compiledStatement, 2);
            int64_t started= sqlite3_column_int64(compiledStatement, 3);
            int64_t lastacive= sqlite3_column_int64(compiledStatement, 4);
            int64_t finished= sqlite3_column_int64(compiledStatement, 5);
            unsigned int score = sqlite3_column_int(compiledStatement, 6);
            unsigned int numQuestions = sqlite3_column_int(compiledStatement, 7);
            unsigned int synced = sqlite3_column_int(compiledStatement, 8);
            NSString *stateGuid = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 9)];
            
            // Create a new animal object with the data from the database
            curr = [[LLQuizState alloc] initWithQuizId:quizId userGuid:userGuid currentQuestionId:currentQuestionId started:started lastactive:lastacive finished:finished score:score numQuestions:numQuestions synced:synced stateGuid:stateGuid];
        }
    }
    else
    {
        NSLog(@"Database error when getCurrentUser: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return curr;
}

-(NSArray*)getUnsyncedQuizState
{
    // Init the animals Array
	NSMutableArray *unsynced = [[NSMutableArray alloc] init];
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select quiz_id, user_guid, currentquestion_id, started, lastactive, finished, score, numquestions, synced, quizstate_guid from QuizState where synced = 0";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {        
        // Loop through the results and add them to the feeds array
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            unsigned int quizId= sqlite3_column_int(compiledStatement, 0);
            NSString* userGuid = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 1)];
            unsigned int currentQuestionId= sqlite3_column_int(compiledStatement, 2);
            int64_t started= sqlite3_column_int64(compiledStatement, 3);
            int64_t lastacive= sqlite3_column_int64(compiledStatement, 4);
            int64_t finished= sqlite3_column_int64(compiledStatement, 5);
            unsigned int score = sqlite3_column_int(compiledStatement, 6);
            unsigned int numQuestions = sqlite3_column_int(compiledStatement, 7);
            unsigned int synced = sqlite3_column_int(compiledStatement, 8);
            NSString *stateGuid = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 9)];
            
            // Create a new animal object with the data from the database
            LLQuizState *curr = [[LLQuizState alloc] initWithQuizId:quizId userGuid:userGuid currentQuestionId:currentQuestionId started:started lastactive:lastacive finished:finished score:score numQuestions:numQuestions synced:synced stateGuid:stateGuid];
            
            [unsynced addObject:curr];
        }
    }
    else
    {
        NSLog(@"Database error when getCurrentUser: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return unsynced;
}

-(LLCurrentUser*)getCurrentUser
{
    // Init the animals Array
	LLCurrentUser *curr = nil;
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select user_guid, session, username from CurrentUser";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        // Loop through the results and add them to the feeds array
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            NSString *userGuid = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 0)];
            NSString *session = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 1)];
            NSString *username = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 2)];
            
            // Create a new animal object with the data from the database
            curr = [[LLCurrentUser alloc] initWithGuid:userGuid session:session username:username];
        }
    }
    else
    {
        NSLog(@"Database error when getCurrentUser: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return curr;
}

-(void)saveCurrentUser:(LLCurrentUser*)currentUser
{
    sqlite3_stmt *stmt=nil;
    
    //insert
    NSString *sql = @"INSERT OR REPLACE INTO CurrentUser(forceone, user_guid, session, username) VALUES(?,?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(stmt, 1, 1);
        sqlite3_bind_text(stmt, 2, [currentUser.userGuid UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_text(stmt, 3, [currentUser.session UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_text(stmt, 4, [currentUser.username UTF8String], -1, SQLITE_TRANSIENT);
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"could not insert currentuser: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}

-(NSArray*)getUnsyncedQuestionUserAnswerWithSum:(BOOL)sum
{
    // Init the animals Array
	NSMutableArray *unsynced = [[NSMutableArray alloc] init];
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement;
    
    if(sum)
    {
        sqlStatement = "select quiz_id, question_id, user_guid, correct, stamp, synced, quizstate_guid from QuestionUserAnswerSum where synced = 0";
    }
    else
    {
        sqlStatement = "select quiz_id, question_id, user_guid, answer, stamp, synced, quizstate_guid from QuestionUserAnswer where synced = 0";
    }
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        // Loop through the results and add them to the feeds array
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            int quizId = sqlite3_column_int(compiledStatement, 0);
            unsigned int questionId = sqlite3_column_int(compiledStatement, 1);
            NSString* userGuid = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 2)];
            int corret = sqlite3_column_int(compiledStatement, 3);
            int64_t stamp = sqlite3_column_int64(compiledStatement, 4);
            int synced = sqlite3_column_int(compiledStatement, 5);
            NSString *stateGuid = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 6)];
            
            // Create a new animal object with the data from the database
            LLDbQuestionUserAnswerSum *curr = [[LLDbQuestionUserAnswerSum alloc] initWithQuizId:quizId questionId:questionId userGuid:userGuid correct:corret stamp:stamp synced:synced stateGuid:stateGuid];
            
            [unsynced addObject:curr];
        }
    }
    else
    {
        NSLog(@"Database error when getUnsyncedQuestionUserAnswerWithSum: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return unsynced;
}

-(void)saveUserAnswers:(NSArray*)userAnswers correct:(BOOL)correct quizId:(int)quizId questionId:(int)questionId stateGuid:(NSString*)stateGuid
{
    int64_t stamp = [LLUtil getCurrentTimeInMilliseconds];
    
    NSString *currentUserGuid = [[LLCommunicationHandler shared] currentUserGuid];
    
    // Save sumation of answer
    [self saveUserAnswerSum:correct quizId:quizId questionId:questionId timestamp:stamp userGuid:currentUserGuid synced:0 stateGuid:stateGuid];
    
    // Save all steps the user set as answer
    [self saveUserAnswers:userAnswers quizId:quizId questionId:questionId timestamp:stamp userGuid:currentUserGuid synced:0 stateGuid:stateGuid];
    
}

-(void)saveUserAnswerSums:(NSArray*)uass
{
    for (LLDbQuestionUserAnswerSum *ua in uass)
    {
        [self saveUserAnswerSum:ua.correct quizId:ua.quizId questionId:ua.questionId timestamp:ua.stamp userGuid:ua.userGuid synced:ua.synced stateGuid:ua.stateGuid];
    }
}

-(void)saveUserAnswers:(NSArray*)uass
{
    for (LLDbQuestionUserAnswerSum *ua in uass)
    {
        [self saveUserAnswer:ua.correct quizId:ua.quizId questionId:ua.questionId timestamp:ua.stamp userGuid:ua.userGuid synced:ua.synced stateGuid:ua.stateGuid];
    }
}

-(void)saveUserAnswerSum:(BOOL)correct quizId:(int)quizId questionId:(int)questionId timestamp:(int64_t)stamp userGuid:(NSString*)userGuid synced:(int)synced stateGuid:(NSString*)stateGuid
{
    sqlite3_stmt *stmt=nil;
    
    //insert
    NSString *sql = @"INSERT OR REPLACE INTO QuestionUserAnswerSum(quiz_id, question_id, user_guid, correct, stamp, synced, quizstate_guid) VALUES(?,?,?,?,?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(stmt, 1, quizId);
        sqlite3_bind_int(stmt, 2, questionId);
        sqlite3_bind_text(stmt, 3, [userGuid UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int(stmt, 4, correct);
        sqlite3_bind_int64(stmt, 5, stamp);
        sqlite3_bind_int(stmt, 6, synced);
        sqlite3_bind_text(stmt, 7, [stateGuid UTF8String], -1, SQLITE_TRANSIENT);
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else
        {
            NSLog(@"could not insert saveUserAnswerSum: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}

-(void)saveUserAnswers:(NSArray*)userAnswers quizId:(int)quizId questionId:(int)questionId timestamp:(int64_t)stamp userGuid:(NSString*)userGuid synced:(int)synced stateGuid:(NSString*)stateGuid
{
    for(NSNumber *ua in userAnswers)
    {
        [self saveUserAnswer:[ua integerValue] quizId:quizId questionId:questionId timestamp:stamp userGuid:userGuid synced:synced stateGuid:stateGuid];
    }
}

-(void)saveUserAnswer:(int)answerIndex quizId:(int)quizId questionId:(int)questionId timestamp:(int64_t)stamp userGuid:(NSString*)userGuid synced:(int)synced stateGuid:(NSString*)stateGuid
{
    sqlite3_stmt *stmt=nil;
    
    //insert
    NSString *sql = @"INSERT OR REPLACE INTO QuestionUserAnswer(quiz_id, question_id, user_guid, answer, stamp, synced, quizstate_guid) VALUES(?,?,?,?,?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(stmt, 1, quizId);
        sqlite3_bind_int(stmt, 2, questionId);
        sqlite3_bind_text(stmt, 3, [userGuid UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int(stmt, 4, answerIndex);
        sqlite3_bind_int64(stmt, 5, stamp);
        sqlite3_bind_int(stmt, 6, synced);
        sqlite3_bind_text(stmt, 7, [stateGuid UTF8String], -1, SQLITE_TRANSIENT);
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"stateGuid: %@ %i %i %@ %i %lli %i", stateGuid, quizId, questionId,userGuid, answerIndex,stamp, synced);
            NSLog(@"could not insert saveUserAnswer: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}

-(NSArray*)getOptionsByQuestionId:(unsigned int)questionId
{
    NSMutableArray *options = [[NSMutableArray alloc] init];
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select otext from QuestionOption where question_id = ? order by option_id;";
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(compiledStatement, 1, questionId);
        
        // Loop through the results and add them to the feeds array
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            NSString *optionText = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 0)];

            NSString *fixedLines = [optionText stringByReplacingOccurrencesOfString:@"\\n" withString:@"\n"];

            [options addObject:fixedLines];
        }
    }
    else
    {
        NSLog(@"Database error when getOptionsByQuestionId: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return options;
}

-(NSArray*)getAnswersByQuestionId:(unsigned int)questionId
{
    NSMutableArray *answers = [[NSMutableArray alloc] init];
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select answer_id from QuestionAnswer where question_id = ? order by answer_id;";
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(compiledStatement, 1, questionId);
        
        // Loop through the results and add them to the feeds array
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            int questionId = sqlite3_column_int(compiledStatement, 0);
            
            // Add the animal object to the animals Array
            [answers addObject:[NSNumber numberWithInt:questionId]];
        }
    }
    else
    {
        NSLog(@"Database error when getOptionsByQuestionId: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return answers;
}

-(NSArray*)loadQuestionsForQuizId:(unsigned int)quizId
{
	NSMutableArray *cases = [[NSMutableArray alloc] init];
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select question_id, qtext, explanation, html from Question where quiz_id = ? order by cindex;";
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(compiledStatement, 1, quizId);
        
        int index = 0;
        // Loop through the results and add them to the feeds array
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            int questionId = sqlite3_column_int(compiledStatement, 0);
            NSString *text = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 1)];
            NSString *explanation = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 2)];
            BOOL html = sqlite3_column_int(compiledStatement, 3) == 1;
            
            NSString *fixedLines = [explanation stringByReplacingOccurrencesOfString:@"\\n" withString:@"\n"];

            NSArray *options = [self getOptionsByQuestionId:questionId];
            NSArray *answers = [self getAnswersByQuestionId:questionId];
            
            LLQuestion *quest = [[LLQuestion alloc] initWithId:questionId text:text options:options answers:answers explanation:fixedLines index:index html:html];
            
            [cases addObject:quest];
            
            index++;
        }
    }
    else
    {
        NSLog(@"Database error when loadQuestionsForQuizId: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return cases;
}

#pragma mark Singleton Methods

+ (id)shared {
    static LLSqlHandler *sharedSH = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedSH = [[self alloc] init];
    });
    return sharedSH;
}

- (id)init
{
    if (self = [super init])
    {
        NSMutableDictionary *buildToResource = [[NSMutableDictionary alloc] init];
        
        [buildToResource setObject:@"questiontables" forKey:[NSNumber numberWithInt:208]];
        
        [buildToResource setObject:@"unsyncquizstate" forKey:[NSNumber numberWithInt:405]];
        
        [buildToResource setObject:@"supportorderstart" forKey:[NSNumber numberWithInt:413]];
        
        [buildToResource setObject:@"htmlsupport" forKey:[NSNumber numberWithInt:459]];
        
        [self checkAndCreateDatabaseWithName:@"obstquiz.db" updateResources:buildToResource];
        
    }
    return self;
}

- (void)dealloc {
    // Should never be called, but just here for clarity really.
}


@end
