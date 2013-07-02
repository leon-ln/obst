//
//  LLCommunicationHandler.m
//  Obstquiz
// 
//  Created by Leon Ljunggren on 2013-02-14.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
// 

#import "LLCurrentUser.h"
#import "LLSqlHandler.h"
#import "LLCommunicationHandler.h"
#import "LLJsonHandler.h"
#import "LLDbQuestion.h"
#import "LLDbQuestionAnswer.h"
#import "LLDbQuestionOption.h"
#import "LLDbQuestionUserAnswerSum.h"
#import "LLQuizState.h"
#import "LLQuizAvailable.h"
#import "LLUtil.h"
#import "LLDbQuiz.h"

@interface LLCommunicationHandler()
{
    @private
    LLCurrentUser *currentUser;
    dispatch_queue_t serialQueue;
}
@end

@implementation LLCommunicationHandler

static NSString *SEVER_URL = @"http://obstrep.2ldev.com/obstquiz/obstquiz.ap";

-(BOOL)pushSyncAvailableQuizzesWithSession:(NSString *)session
{
    NSArray *candCases = [[LLSqlHandler shared] getUnsyncedAvailableQuizzes];
    
    if([candCases count] == 0)
    {
        // No candidates to sync
        return YES;
    }
    
    NSMutableArray *jsonable = [[NSMutableArray alloc] init];
    
    NSMutableDictionary *dict;
    for(LLQuizAvailable *cand in candCases)
    {
        dict = [[NSMutableDictionary alloc] init];
        
        [dict setValue:[NSNumber numberWithInt:cand.quizId] forKey:@"quizid"];
        [dict setValue:cand.userGuid forKey:@"userguid"];
        [dict setValue:[NSNumber numberWithLongLong:cand.dateavailable] forKey:@"dateavailable"];
        
        [jsonable addObject:dict];
    }
    
    int returnCode = [LLJsonHandler uploadObjects:jsonable action:@"pushquizavailable" session:session url:SEVER_URL];
    
    if(returnCode == 200)// || returnCode == 400)
    {
        int synced = 1;
        
//        if(returnCode == 400)
//        {
//            // Bad request synced, don't try to sync this again
//            synced = 2;
//        }
        
        // Upload suncceeded, mark candidates as synced.
        for(LLQuizAvailable *cand in candCases)
        {
            [cand setSynced:synced];
            
            [[LLSqlHandler shared] saveQuizAvailable:cand];
        }
        
        return YES;
    }
    
    return NO;
}

-(BOOL)pushSyncQuizStateWithSession:(NSString *)session
{
    NSArray *candCases = [[LLSqlHandler shared] getUnsyncedQuizState];
    
    if([candCases count] == 0)
    {
        // No candidates to sync
        return YES;
    }
    
    NSMutableArray *jsonable = [[NSMutableArray alloc] init];
    
    NSMutableDictionary *dict;
    for(LLQuizState *cand in candCases)
    {
        dict = [[NSMutableDictionary alloc] init];
        
        [dict setValue:[NSNumber numberWithInt:cand.quizId] forKey:@"quizid"];
        [dict setValue:cand.userGuid forKey:@"userguid"];
        [dict setValue:[NSNumber numberWithInt:cand.currentQuestionId] forKey:@"currentquestionid"];
        [dict setValue:[NSNumber numberWithLongLong:cand.started] forKey:@"started"];
        [dict setValue:[NSNumber numberWithLongLong:cand.lastacive] forKey:@"lastactive"];
        [dict setValue:[NSNumber numberWithLongLong:cand.finished] forKey:@"finished"];
        [dict setValue:[NSNumber numberWithInt:cand.score] forKey:@"score"];
        [dict setValue:[NSNumber numberWithInt:cand.numQuestions] forKey:@"numquestions"];
        [dict setValue:cand.stateGuid forKey:@"quizstateguid"];
        
        [jsonable addObject:dict];
    }
    
    int returnCode = [LLJsonHandler uploadObjects:jsonable action:@"pushquizstate" session:session url:SEVER_URL];
    
    if(returnCode == 200)// || returnCode == 400)
    {
        int synced = 1;
        
//        if(returnCode == 400)
//        {
//            // Bad request synced, don't try to sync this again
//            synced = 2;
//        }
        
        // Upload suncceeded, mark candidates as synced.
        for(LLQuizState *cand in candCases)
        {
            [cand setSynced:synced];
            
            [[LLSqlHandler shared] saveQuizState:cand];
        }

        return YES;
    }
    
    return NO;
}


-(BOOL)pushSyncQuestionUserAnswerWithSession:(NSString *)session sum:(BOOL)sum
{
    NSArray *candCases = [[LLSqlHandler shared] getUnsyncedQuestionUserAnswerWithSum:sum];
    
    if([candCases count] == 0)
    {
        // No candidates to sync
        return YES;
    }
    
    NSMutableArray *jsonable = [[NSMutableArray alloc] init];
    
    NSMutableDictionary *dict;
    for(LLDbQuestionUserAnswerSum *cand in candCases)
    {
        dict = [[NSMutableDictionary alloc] init];
        
        [dict setValue:[NSNumber numberWithInt:cand.quizId] forKey:@"quizid"];
        [dict setValue:[NSNumber numberWithInt:cand.questionId] forKey:@"questionid"];
        [dict setValue:cand.userGuid forKey:@"userguid"];
        [dict setValue:[NSNumber numberWithInt:cand.correct] forKey:@"answer"];
        [dict setValue:[NSNumber numberWithLongLong:cand.stamp] forKey:@"stamp"];
        [dict setValue:cand.stateGuid forKey:@"quizstateguid"];
        
        [jsonable addObject:dict];
    }
    
    NSString *action;
    
    if(sum)
    {
        action = @"pushuseranswersums";
    }
    else
    {
        action = @"pushuseranswer";
    }
    
    int returnCode = [LLJsonHandler uploadObjects:jsonable action:action session:session url:SEVER_URL];
    
    if(returnCode == 200)// || returnCode == 400)
    {
        int synced = 1;
        
//        if(returnCode == 400)
//        {
//            // Bad request synced, don't try to sync this again
//            synced = 2;
//        }
        
        // Upload suncceeded, mark candidates as synced.
        for(LLDbQuestionUserAnswerSum *cand in candCases)
        {
            [cand setSynced:synced];
        }
        
        if(sum)
        {
            [[LLSqlHandler shared] saveUserAnswerSums:candCases];
        }
        else
        {
            [[LLSqlHandler shared] saveUserAnswers:candCases];
        }
        
        
        return YES;
    }
    else
    {
        NSLog(@"Unknown return code when syncing pushSyncQuestionUserAnswerWithSession: %i", returnCode);
    }
    
    return NO;
}

-(BOOL)syncWholeQuestionsWithSession:(NSString*)session modified:(int64_t)modified
{
    //int max = [[LLSqlHandler shared] getMaxQuestionId];
    
    BOOL result = YES;
    
    result = [self syncQuestionOptionsWithSession:session modified:modified];
    result = [self syncQuestionAnswersWithSession:session modified:modified] && result;
    result = [self syncQuestionsWithSession:session modified:modified] && result;
    
//    // Update the quiz table with the new question ids
//    [[LLSqlHandler shared] fixQuizTable];
    
    return result;
}

-(BOOL)syncQuestionOptionsWithSession:(NSString*)session modified:(int64_t)modified
{
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullquestionoptions" modified:modified session:session url:SEVER_URL];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting questions");
        
        return NO;
    }
    
    NSData *data = [jsonResponse dataUsingEncoding:NSUTF8StringEncoding];
    
    NSError *e = nil;
    NSArray *jsonArray = [NSJSONSerialization JSONObjectWithData: data options: NSJSONReadingMutableContainers error: &e];
    
    if (!jsonArray)
    {
        NSLog(@"Error parsing JSON: %@", e);
        return NO;
    }
    else
    {
        if ([jsonArray count] == 0) {
            // No new cases
            return YES;
        }
        
        NSMutableArray *questions = [[NSMutableArray alloc] init];
        
        LLDbQuestionOption *cas;
        
        for(NSDictionary *item in jsonArray)
        {
            NSNumber *num = [item valueForKey:@"questionid"];
            
            int questionid = [num intValue];
            
            num = [item valueForKey:@"optionid"];
            int optionId = [num intValue];
            
            NSString *otext = [item valueForKey:@"otext"];
            
            cas = [[LLDbQuestionOption alloc] initWithQuestionId:questionid optionId:optionId otext:otext];
            
            [questions addObject:cas];
        }
        
        [[LLSqlHandler shared] saveQuestionOptions:questions];
        
        return YES;
    }
}


-(BOOL)syncQuestionAnswersWithSession:(NSString*)session modified:(int64_t)modified
{
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullquestionanswers" modified:modified session:session url:SEVER_URL];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting questionanswers");
        
        return NO;
    }
    
    NSData *data = [jsonResponse dataUsingEncoding:NSUTF8StringEncoding];
    
    NSError *e = nil;
    NSArray *jsonArray = [NSJSONSerialization JSONObjectWithData: data options: NSJSONReadingMutableContainers error: &e];
    
    if (!jsonArray)
    {
        NSLog(@"Error parsing JSON: %@", e);
        return NO;
    }
    else
    {
        if ([jsonArray count] == 0) {
            // No new cases
            return YES;
        }
        
        NSMutableArray *questions = [[NSMutableArray alloc] init];
        
        LLDbQuestionAnswer *cas;
        
        for(NSDictionary *item in jsonArray)
        {
            NSNumber *num = [item valueForKey:@"questionid"];
            
            int questionid = [num intValue];
            
            num = [item valueForKey:@"answerid"];
            int answerId = [num intValue];
            
            cas = [[LLDbQuestionAnswer alloc] initWithQuestionId:questionid answerId:answerId];
            
            [questions addObject:cas];
        }
        
        [[LLSqlHandler shared] saveQuestionAnswers:questions];
        
        return YES;
    }
}

-(BOOL)syncQuestionsWithSession:(NSString*)session modified:(int64_t)modified
{
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullquestions" modified:modified session:session url:SEVER_URL];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting questions");
        
        return NO;
    }
    
    NSData *data = [jsonResponse dataUsingEncoding:NSUTF8StringEncoding];
    
    NSError *e = nil;
    NSArray *jsonArray = [NSJSONSerialization JSONObjectWithData: data options: NSJSONReadingMutableContainers error: &e];
    
    if (!jsonArray)
    {
        NSLog(@"Error parsing JSON: %@", e);
        return NO;
    }
    else
    {
        if ([jsonArray count] == 0) {
            // No new cases
            return YES;
        }
        
        NSMutableArray *questions = [[NSMutableArray alloc] init];
        
        LLDbQuestion *cas;
        
        for(NSDictionary *item in jsonArray)
        {
            NSNumber *num = [item valueForKey:@"questionid"];
            
            int questionid = [num intValue];
            
            num = [item valueForKey:@"quizid"];
            int quizId = [num intValue];
            
            NSString *qtext = [item valueForKey:@"qtext"];
            NSString *explanation = [item valueForKey:@"explanation"];
            
            num = [item valueForKey:@"html"];
            BOOL html = [num boolValue];
            
            num = [item valueForKey:@"cindex"];
            int cindex = [num intValue];

            
            cas = [[LLDbQuestion alloc] initWithQuestionId:questionid quizId:quizId qtext:qtext explanation:explanation cindex:cindex html:html];
            
            [questions addObject:cas];
        }
        
        [[LLSqlHandler shared] saveQuestions:questions];
        
        return YES;
    }
}

-(BOOL)syncQuizsWithSession:(NSString*)session modified:(int64_t)modified
{
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullquizs" modified:modified session:session url:SEVER_URL];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting questions");
        
        return NO;
    }
    
    NSData *data = [jsonResponse dataUsingEncoding:NSUTF8StringEncoding];
    
    NSError *e = nil;
    NSArray *jsonArray = [NSJSONSerialization JSONObjectWithData: data options: NSJSONReadingMutableContainers error: &e];
    
    if (!jsonArray)
    {
        NSLog(@"Error parsing JSON: %@", e);
        return NO;
    }
    else
    {
        if ([jsonArray count] == 0) {
            // No new cases
            return YES;
        }
        
        NSMutableArray *questions = [[NSMutableArray alloc] init];
        
        LLDbQuiz *cas;
        
        for(NSDictionary *item in jsonArray)
        {
            NSNumber *num = [item valueForKey:@"quizid"];
            int quizId = [num intValue];
            
            num = [item valueForKey:@"cindex"];
            int cindex = [num intValue];
            
            
            cas = [[LLDbQuiz alloc] initWithQuizId:quizId cindex:cindex];
            
            [questions addObject:cas];
        }
        
        [[LLSqlHandler shared] saveQuizs:questions];
        
        return YES;
    }
}

-(BOOL)syncQuizAvailableWithSession:(NSString*)session modified:(int64_t)modified
{
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullquizavailable" modified:modified session:session url:SEVER_URL];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting quiz available");
        
        return NO;
    }
    
    NSData *data = [jsonResponse dataUsingEncoding:NSUTF8StringEncoding];
    
    NSError *e = nil;
    NSArray *jsonArray = [NSJSONSerialization JSONObjectWithData: data options: NSJSONReadingMutableContainers error: &e];
    
    if (!jsonArray)
    {
        NSLog(@"Error parsing JSON: %@", e);
        return NO;
    }
    else
    {
        if ([jsonArray count] == 0) {
            // No new cases
            return YES;
        }
        
        LLQuizAvailable *cas;
        
        for(NSDictionary *item in jsonArray)
        {
            NSNumber *num = [item valueForKey:@"quizid"];
            
            int quizid = [num intValue];
            
            num = [item valueForKey:@"dateavailable"];
            int64_t dateavailable = [num longLongValue];
            
            NSString *userGuid = [item valueForKey:@"userguid"];
            
            cas = [[LLQuizAvailable alloc] initWithQuizId:quizid userGuid:userGuid dateavailable:dateavailable synced:1];
            
            [[LLSqlHandler shared] saveQuizAvailable:cas];
        }
        
        return YES;
    }
}

-(BOOL)syncQuizStateWithSession:(NSString*)session modified:(int64_t)modified
{
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullquizstate" modified:modified session:session url:SEVER_URL];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting quiz states");
        
        return NO;
    }
    
    NSData *data = [jsonResponse dataUsingEncoding:NSUTF8StringEncoding];
    
    NSError *e = nil;
    NSArray *jsonArray = [NSJSONSerialization JSONObjectWithData: data options: NSJSONReadingMutableContainers error: &e];
    
    if (!jsonArray)
    {
        NSLog(@"Error parsing JSON: %@", e);
        return NO;
    }
    else
    {
        if ([jsonArray count] == 0) {
            // No new cases
            return YES;
        }
        
        LLQuizState *cas;
        
        for(NSDictionary *item in jsonArray)
        {
            NSNumber *num = [item valueForKey:@"quizid"];
            
            int quizid = [num intValue];
            NSString *userGuid = [item valueForKey:@"userguid"];
            
            num = [item valueForKey:@"currentquestionid"];
            int currentQuestionId = [num intValue];
            
            num = [item valueForKey:@"started"];
            int64_t started = [num longLongValue];
            
            num = [item valueForKey:@"lastactive"];
            int64_t lastactive = [num longLongValue];
            
            num = [item valueForKey:@"finished"];
            int64_t finished = [num longLongValue];
            
            num = [item valueForKey:@"score"];
            int score = [num intValue];
            
            num = [item valueForKey:@"numquestions"];
            int numquestions = [num intValue];
            
            NSString *quizstateguid = [item valueForKey:@"quizstateguid"];
            
            cas = [[LLQuizState alloc] initWithQuizId:quizid userGuid:userGuid currentQuestionId:currentQuestionId started:started lastactive:lastactive finished:finished score:score numQuestions:numquestions synced:1 stateGuid:quizstateguid];
            
            [[LLSqlHandler shared] saveQuizState:cas];
        }
        
        return YES;
    }
}

-(BOOL)syncStartdateWithSession:(NSString*)session modified:(int64_t)modified
{
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullstartdate" modified:modified session:session url:SEVER_URL];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting quiz states");
        
        return NO;
    }
    
    NSData *data = [jsonResponse dataUsingEncoding:NSUTF8StringEncoding];
    
    NSError *e = nil;
    NSArray *jsonArray = [NSJSONSerialization JSONObjectWithData: data options: NSJSONReadingMutableContainers error: &e];
    
    if (!jsonArray)
    {
        NSLog(@"Error parsing JSON: %@", e);
        return NO;
    }
    else
    {
        if ([jsonArray count] == 0) {
            // No new cases
            return YES;
        }
        
        for(NSDictionary *item in jsonArray)
        {
            NSNumber *num = [item valueForKey:@"startdate"];
            int64_t started = [num longLongValue];
            
            [[LLSqlHandler shared] saveStartdate:started];
        }
        
        return YES;
    }
}

-(NSString*)currentUsername
{
    if(currentUser)
    {
        return currentUser.username;
    }
    else {
        NSLog(@"Tried to get current user guid when no one is logged in");
        return @"error";
    }
}

-(NSString*)currentUserGuid
{
    if(currentUser)
    {
        return currentUser.userGuid;
    }
    else {
        NSLog(@"Tried to get current user guid when no one is logged in");
        return @"error";
    }
}

-(BOOL)isLoggedIn
{
    currentUser = [[LLSqlHandler shared] getCurrentUser];
    
    if(currentUser)
    {
        return YES;
    }
    
    return NO;
}

-(BOOL)loginWithUsername:(NSString*)username password:(NSString*)password
{
    LLCurrentUser *newCurrent = [self doLoginWithUsername:username password:password];
    
    if(newCurrent)
    {
        currentUser = newCurrent;
        
        [[LLSqlHandler shared] saveCurrentUser:currentUser];
        
        return YES;
    }
    
    return NO;
}

-(LLCurrentUser*)doLoginWithUsername:(NSString*)username password:(NSString*)password
{
    //obstrep/obstrep
    NSString *resp = [LLJsonHandler doHttpRequestWithUsername:username password:password url:SEVER_URL];
    
    if([resp length] == 0)
    {
        NSLog(@"Empty response from server when logging in!");
        
        return nil;
    }
    
    NSData *data = [resp dataUsingEncoding:NSUTF8StringEncoding];
    
    NSError *e = nil;
    NSDictionary *dict = [NSJSONSerialization JSONObjectWithData: data options: NSJSONReadingMutableContainers error: &e];
    
    if (!dict)
    {
        NSLog(@"Error parsing JSON: %@", e);
        return nil;
    }
    else
    {
        LLCurrentUser *user;
        
        NSString *session = [dict valueForKey:@"session"];
        
        NSString *userGuid = [dict valueForKey:@"userguid"];
        
        NSString *username = [dict valueForKey:@"username"];
        

        user = [[LLCurrentUser alloc] initWithGuid:userGuid session:session username:username];
        
        return user;
    }
}


-(BOOL)doPushSync
{
    BOOL success = false;
    
    if([self haveConnection])
    {
        success = [self pushSyncQuestionUserAnswerWithSession:[currentUser session] sum:YES];
        success = [self pushSyncQuestionUserAnswerWithSession:[currentUser session] sum:NO] && success;
        success = [self pushSyncQuizStateWithSession:[currentUser session]] && success;
        success = [self pushSyncAvailableQuizzesWithSession:[currentUser session]] && success;
        
        if(!success)
        {
            NSLog(@"Failed push sync, trying again next change or at startup");
        }
    }
    
    return success;
}

-(BOOL)doPullSync
{
    BOOL success = false;
    
    if([self haveConnection])
    {
        int64_t lastModified = [[LLSqlHandler shared] getLastPull];
        int64_t nowPull = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self syncQuizStateWithSession:[currentUser session] modified:lastModified];
        success = [self syncStartdateWithSession:[currentUser session] modified:lastModified] && success;
        success = [self syncQuizAvailableWithSession:[currentUser session] modified:lastModified] && success;
        success = [self syncWholeQuestionsWithSession:[currentUser session] modified:lastModified] && success;
        success = [self syncQuizsWithSession:[currentUser session] modified:lastModified] && success;
        
        if(success)
        {
            [[LLSqlHandler shared] saveLastPull:nowPull];
        }
    }
    
    return success;
}

-(BOOL)haveConnection
{
    if (currentUser && [LLJsonHandler doHttpRequestWithValidateSession:currentUser.session url:SEVER_URL])
    {
        return YES;
    }
    
    return NO;
}

-(void)pushSync
{
    if(currentUser)
    {
        dispatch_async(serialQueue, ^{
            [self doPushSync];
        });
    }
    else
    {
        NSLog(@"Tried to push sync without current user");
    }
}

/**
 * Sync data with locking, only used when logging in a user
 */
-(void)syncData
{
    currentUser = [[LLSqlHandler shared] getCurrentUser];
    
    if(currentUser)
    {
        // Do pull sync with wait to load, so we have the whole picture before we do anything else
        dispatch_sync(serialQueue, ^{
            [self doPushSync];
            [self doPullSync];
        });
        
        NSLog(@"Data synced");
    }
}

/**
 * Sync data without locking, for whenthe progrm is running
 */
-(void)asyncData
{
    currentUser = [[LLSqlHandler shared] getCurrentUser];
    
    if(currentUser)
    {
        // Do pull sync with wait to load, so we have the whole picture before we do anything else
        dispatch_async(serialQueue, ^{
            [self doPushSync];
            [self doPullSync];
        });
        
        NSLog(@"Data asynced");
    }
}



//-(void)pushTimer
//{
//    @synchronized(self)
//    {
//        if(dirtyData && [self haveConnection])
//        {
//            if([self doPushSync])
//            {
//                dirtyData = NO;
//            }
//            else
//            {
//                NSLog(@"Push sync failed, trying again next timer fire.");
//            }
//        }
//    }
//}
//
//-(void)pullTimer
//{
//    if([self haveConnection])
//    {
//        if(![self doPullSync])
//        {
//            NSLog(@"Pull sync failed, trying again next timer fire");
//        }
//    }
//}

#pragma mark Singleton Methods

+ (id)shared {
    static LLCommunicationHandler *sharedCH = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedCH = [[self alloc] init];
    });
    return sharedCH;
}

- (id)init
{
    if (self = [super init])
    {
        serialQueue = dispatch_queue_create("com.2ldev.obstquiz.commhandler", DISPATCH_QUEUE_SERIAL);
//        // Timer fo pushing out data to the server, such as the candidate cases and new candidates
//        [NSTimer scheduledTimerWithTimeInterval:10.0
//                                         target:self
//                                       selector:@selector(pushTimer)
//                                       userInfo:nil
//                                        repeats:YES];
//        
//        // Timer for puling data form the server, such as new cases and candidates from other persons
//        [NSTimer scheduledTimerWithTimeInterval:300.0
//                                         target:self
//                                       selector:@selector(pullTimer)
//                                       userInfo:nil
//                                        repeats:YES];
        
    }
    return self;
}

- (void)dealloc {
}

@end
