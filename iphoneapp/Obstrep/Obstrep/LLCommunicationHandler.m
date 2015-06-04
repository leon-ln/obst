//
//  LLCommunicationHandler.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-13.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import "LLCommunicationHandler.h"
#import "LLCaseHead.h"
#import "LLSqlHandler.h"
#import "LLCandidate.h"
#import "LLCandidateCaseHead.h"
#import "LLCurrentUser.h"
#import "LLOperator.h"
#import "LLJsonHandler.h"
#import "LLDbCandidateCaseProcedure.h"
#import "LLDbCandidateCaseProcedureGlobal.h"
#import "LLDbCandidateCaseProcedureOption.h"
#import "LLDbCaseProcedure.h"
#import "LLDbCaseProcedureOption.h"
#import "LLDbSessionCase.h"
#import "LLSessionState.h"
#import "LLUtil.h"
#import "LLDbSession.h"

@interface LLCommunicationHandler()
{
    @private
    LLCurrentUser *currentUser;
}
@end

@implementation LLCommunicationHandler

static NSString *SEVER_URL = @"https://obstrep.2ldev.com/obstrep_test/primer.ap";


-(int)getCurrentHospitalId
{
    if(currentUser)
    {
        return currentUser.hospitalId;
    }
    else {
        NSLog(@"Tried to get operator id when no one is logged in");
        return -1;
    }
}

-(int)getCurrentOperatorId
{
    if(currentUser)
    {
        return currentUser.operatorId;
    }
    else {
        NSLog(@"Tried to get operator id when no one is logged in");
        return -1;
    }
}

-(BOOL)isLoggedIn
{
    if (currentUser)
    {
        return YES;
    }
    
    return NO;
}

-(BOOL)loginWithUsername:(NSString*)username password:(NSString*)password responseCode:(NSInteger*)responseCode
{
    LLCurrentUser *newCurrent = [self doLoginWithUsername:username password:password responseCode:responseCode];
    
    if(newCurrent)
    {
        currentUser = newCurrent;
        
        [[LLSqlHandler shared] saveCurrentUser:currentUser];
        
        return YES;
    }
    
    return NO;
}

-(LLCurrentUser*)doLoginWithUsername:(NSString*)username password:(NSString*)password responseCode:(NSInteger*)responseCode
{
    NSString *resp = [LLJsonHandler doHttpRequestWithUsername:username password:password url:SEVER_URL responseCode:responseCode];
    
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
        
        NSNumber *num = [dict valueForKey:@"operatorid"];
        
        int operatorId = [num intValue];
        
        num = [dict valueForKey:@"hospitalid"];
        int hospitalid = [num intValue];
        
        num = [dict valueForKey:@"persistent"];
        int persistent = [num intValue];
        
        user = [[LLCurrentUser alloc] initWithOperatorId:operatorId hospitalId:hospitalid session:session persistent:persistent];
        
        return user;
    }
}

-(BOOL)pullSyncSessionsWithSession:(NSString*)session modified:(int64_t)modified
{
    NSInteger respCode = 0;
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullsessions" modified:modified session:session url:SEVER_URL responseCode:&respCode];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting sessions");
        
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
        
        NSMutableArray *cases = [[NSMutableArray alloc] init];
        
        LLDbSession *cas;
        
        for(NSDictionary *item in jsonArray)
        {
            NSNumber *num = [item valueForKey:@"id"];
            int sessionId = [num intValue];
            num = [item valueForKey:@"cindex"];
            int cindex = [num intValue];
            
            
            cas = [[LLDbSession alloc] initWithId:sessionId cindex:cindex];
            
            [cases addObject:cas];
        }
        
        [[LLSqlHandler shared] saveSessions:cases];
        
        return YES;
    }
}

-(BOOL)pullSyncSessionCasesWithSession:(NSString*)session modified:(int64_t)modified
{
    NSInteger respCode = 0;
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullsessioncases" modified:modified session:session url:SEVER_URL responseCode:&respCode];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting sessioncases");
        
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
        
        NSMutableArray *cases = [[NSMutableArray alloc] init];
        
        LLDbSessionCase *cas;
        
        for(NSDictionary *item in jsonArray)
        {
            NSNumber *num = [item valueForKey:@"sessionid"];
            int sessionId = [num intValue];
            num = [item valueForKey:@"caseid"];
            int caseId = [num intValue];
            num = [item valueForKey:@"casetype"];
            int caseType = [num intValue];
            num = [item valueForKey:@"cindex"];
            int cindex = [num intValue];
  
            
            cas = [[LLDbSessionCase alloc] initWithId:sessionId caseId:caseId caseType:caseType cindex:cindex];
            
            [cases addObject:cas];
        }
        
        [[LLSqlHandler shared] saveSessionCases:cases];
        
        return YES;
    }
}

-(BOOL)pullSyncCaseProceduresWithSession:(NSString*)session modified:(int64_t)modified
{
    NSInteger respCode = 0;
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullcaseprocedures" modified:modified session:session url:SEVER_URL responseCode:&respCode];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting caseprocedures");
        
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
        
        NSMutableArray *cases = [[NSMutableArray alloc] init];
        
        LLDbCaseProcedure *cas;
        
        for(NSDictionary *item in jsonArray)
        {
            NSNumber *num = [item valueForKey:@"id"];
            int caseId = [num intValue];
            
//            NSLog(@"%d",caseId);

            NSString *description = [item valueForKey:@"description"];
            
            num = [item valueForKey:@"globalratingid"];
            int globalRatingId = [num intValue];
            
            cas = [[LLDbCaseProcedure alloc] initWithCaseProcedureId:caseId description:description globalRatingId:globalRatingId];
            
            [cases addObject:cas];
        }
        
        [[LLSqlHandler shared] saveCaseProcedures:cases];
        
        return YES;
    }
}

-(BOOL)pullSyncCaseProcedureOptionsWithSession:(NSString*)session modified:(int64_t)modified
{
    NSInteger respCode = 0;
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullcaseprocedureoptions" modified:modified session:session url:SEVER_URL responseCode:&respCode];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting caseprocedureoptions");
        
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
        
        NSMutableArray *cases = [[NSMutableArray alloc] init];
        
        LLDbCaseProcedureOption *cas;
        
        for(NSDictionary *item in jsonArray)
        {
            NSNumber *num = [item valueForKey:@"caseprocedureid"];
            int caseId = [num intValue];
            
            num = [item valueForKey:@"optionid"];
            int optionID = [num intValue];
            
//            NSLog(@"%d %d",caseId,optionID);
            
            NSString *otext = [item valueForKey:@"otext"];
            
            num = [item valueForKey:@"subid"];
            int subId = [num intValue];
            
            cas = [[LLDbCaseProcedureOption alloc] initWithCaseProcedureId:caseId optionId:optionID subId:subId otext:otext];
            
            [cases addObject:cas];
        }
        
        int64_t start = [LLUtil getCurrentTimeInMilliseconds];
        
        [[LLSqlHandler shared] saveCaseProcedureOptions:cases];
        
        int64_t timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Saved case procedure options %lld", timeTaken);

        
        return YES;
    }
}
                    
                    
-(BOOL)pullSyncCaseHeadsWithSession:(NSString*)session modified:(int64_t)modified
{
    NSInteger respCode = 0;
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullcaseheads" modified:modified session:session url:SEVER_URL responseCode:&respCode];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting caseheads");
        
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
        
        NSMutableArray *cases = [[NSMutableArray alloc] init];
        
        LLCaseHead *cas;
        
        for(NSDictionary *item in jsonArray) 
        {
            NSNumber *num = [item valueForKey:@"id"];
            
            int caseId = [num intValue];
            
            num = [item valueForKey:@"fixPosition"];
            int fixPosition = [num intValue];
            
            num = [item valueForKey:@"fixStation"];
            int fixStation = [num intValue];
            
            NSString *description = [item valueForKey:@"description"];
            
            cas = [[LLCaseHead alloc] initWithId:caseId fixStation:fixStation fixPosition:fixPosition description:description index:[cases count]];
            
            [cases addObject:cas];
        }
        
        [[LLSqlHandler shared] saveCaseHeads:cases];
        
        return YES;
    }
}

-(BOOL)pullSyncCandidatesWithSession:(NSString*)session modified:(int64_t)modified
{
    NSInteger respCode = 0;
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullcandidates" modified:modified session:session url:SEVER_URL responseCode:&respCode];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting candidates");
        
        return NO;
    }
    
    NSData *data = [jsonResponse dataUsingEncoding:NSUTF8StringEncoding];
    
    NSError *e = nil;
    NSArray *jsonArray = [NSJSONSerialization JSONObjectWithData: data options: NSJSONReadingMutableContainers error: &e];
    
    if (!jsonArray) 
    {
        NSLog(@"Error parsing candidates JSON: %@", e);
        return NO;
    } 
    else 
    {
        if ([jsonArray count] == 0) {
            // No new cases
            return YES;
        }
        
        NSMutableArray *cases = [[NSMutableArray alloc] init];
        
        LLCandidate *cas;
        
        for(NSDictionary *item in jsonArray) 
        {
            NSNumber *num;
            
            NSString *guid = [item valueForKey:@"guid"];
            NSString *firstname = [item valueForKey:@"firstname"];
            NSString *lastname = [item valueForKey:@"lastname"];
            
            num = [item valueForKey:@"hospitalid"];
            int hospitalId = [num intValue];
            
            num = [item valueForKey:@"lastactive"];
            int64_t lastactive = [num longLongValue];
            
            cas = [[LLCandidate alloc] initWithFirstname:firstname lastname:lastname guid:guid hospitalId:hospitalId synced:1 lastActive:lastactive];
            
            [cases addObject:cas];
        }
        
        [[LLSqlHandler shared] saveCandidates:cases];
        
        return YES;
    }
}

-(BOOL)pushSyncCandidatesWithSession:(NSString*)session hospitalId:(int)hospitalId
{
    NSMutableArray *candidates = [[LLSqlHandler shared] getCandidatesWithOnlyUnSynced:true hospitalId:hospitalId];
    
    if([candidates count] == 0)
    {
        // No candidates to sync
        return YES;
    }
    
    NSMutableArray *jsonable = [[NSMutableArray alloc] init];
    
    NSMutableDictionary *dict;
    for(LLCandidate *cand in candidates)
    {
        dict = [[NSMutableDictionary alloc] init];
        
        [dict setValue:cand.firstname forKey:@"firstname"];
        [dict setValue:cand.lastname forKey:@"lastname"];
        [dict setValue:cand.guid forKey:@"guid"];
        [dict setValue:[NSNumber numberWithLongLong:cand.lastActive] forKey:@"lastactive"];
        [dict setValue:[NSNumber numberWithInt:cand.hospitalId] forKey:@"hospitalid"];
        
        [jsonable addObject:dict];
    }
    
    int returnCode = [LLJsonHandler uploadObjects:jsonable action:@"pushcandidates" session:session url:SEVER_URL];
    
    if(returnCode == 200)
    {
        int synced = 1;
        
        // Upload suncceeded, mark candidates as synced.
        for(LLCandidate *cand in candidates)
        {
            [cand setSynced:synced];
            
            [[LLSqlHandler shared] saveCandidate:cand];
        }
        
        return YES;
    }
    
    NSLog(@"Failed to sync candidates");
    
    return NO;
}

-(BOOL)pushSyncCandidateCaseProcedureWithSession:(NSString *)session
{
    NSArray *candCases = [[LLSqlHandler shared] getCandidateCaseProcedureUnsynced];
    
    if([candCases count] == 0)
    {
        return YES;
    }
    
    NSMutableArray *jsonable = [[NSMutableArray alloc] init];
    
    NSMutableDictionary *dict;
    for(LLDbCandidateCaseProcedure *cand in candCases)
    {
        dict = [[NSMutableDictionary alloc] init];
        
        [dict setValue:[NSNumber numberWithInt:cand.sessionId] forKey:@"sessionid"];
        [dict setValue:cand.candidateGuid forKey:@"candidateguid"];
        [dict setValue:[NSNumber numberWithInt:cand.operatorId] forKey:@"operatorid"];
        [dict setValue:[NSNumber numberWithInt:cand.caseProcedureId] forKey:@"caseprocedureid"];
        [dict setValue:[NSNumber numberWithLongLong:cand.modified] forKey:@"modified"];
        [dict setValue:[NSNumber numberWithInt:cand.skipped] forKey:@"skipped"];
        
        [jsonable addObject:dict];
    }
    
    int returnCode = [LLJsonHandler uploadObjects:jsonable action:@"pushccprocedure" session:session url:SEVER_URL];
    
    if(returnCode == 200)
    {
        int synced = 1;
        
        // Upload suncceeded, mark candidates as synced.
        for(LLDbCandidateCaseProcedure *cand in candCases)
        {
            [cand setSynced:synced];
            
            [[LLSqlHandler shared] saveCandidateCaseProcedure:cand];
        }
        
        return YES;
    }
    
    return NO;
}

-(BOOL)pullSyncCandidateCaseProcedureWithSession:(NSString*)session modified:(int64_t)modified
{
    NSInteger respCode = 0;
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullccprocedure" modified:modified session:session url:SEVER_URL responseCode:&respCode];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting cc procedure");
        
        return NO;
    }
    
    NSData *data = [jsonResponse dataUsingEncoding:NSUTF8StringEncoding];
    
    NSError *e = nil;
    NSArray *jsonArray = [NSJSONSerialization JSONObjectWithData: data options: NSJSONReadingMutableContainers error: &e];
    
    if (!jsonArray)
    {
        NSLog(@"Error parsing operators JSON: %@", e);
        return NO;
    }
    else
    {
        if ([jsonArray count] == 0) {
            // No new cases
            return YES;
        }
        
        LLDbCandidateCaseProcedure *cas;
        
        for(NSDictionary *item in jsonArray)
        {
            NSNumber *num;
            
            num = [item valueForKey:@"sessionid"];
            int sessionId = [num intValue];
            
            NSString *candidateGuid = [item valueForKey:@"candidateguid"];
            
            num = [item valueForKey:@"operatorid"];
            int operatorId = [num intValue];
            
            num = [item valueForKey:@"caseprocedureid"];
            int caseprocedureid = [num intValue];
            
            num = [item valueForKey:@"modified"];
            int64_t modified = [num longLongValue];
            
            num = [item valueForKey:@"skipped"];
            int skipped = [num intValue];
            
            int synced = 1;
            
            
            cas = [[LLDbCandidateCaseProcedure alloc] initWithSessionId:sessionId candidateGuid:candidateGuid operatorId:operatorId caseProcedureId:caseprocedureid modified:modified synced:synced skipped:skipped];
            
            [[LLSqlHandler shared] saveCandidateCaseProcedure:cas];
        }
        
        return YES;
    }
}

-(BOOL)pushSyncCandidateCaseProcedureGlobalRatingWithSession:(NSString *)session
{
    NSMutableArray *candCases = [[LLSqlHandler shared] getGlobalRatingUnsynced];
    
    if([candCases count] == 0)
    {
        return YES;
    }
    
    NSMutableArray *jsonable = [[NSMutableArray alloc] init];
    
    NSMutableDictionary *dict;
    for(LLDbCandidateCaseProcedureGlobal *cand in candCases)
    {
        dict = [[NSMutableDictionary alloc] init];
        
        [dict setValue:[NSNumber numberWithInt:cand.sessionId] forKey:@"sessionid"];
        [dict setValue:cand.candidateGuid forKey:@"candidateguid"];
        [dict setValue:[NSNumber numberWithInt:cand.operatorId] forKey:@"operatorid"];
        [dict setValue:[NSNumber numberWithInt:cand.caseProcedureId] forKey:@"caseprocedureid"];
        [dict setValue:[NSNumber numberWithInt:cand.ratingIndex] forKey:@"ratingindex"];
        [dict setValue:[NSNumber numberWithInt:cand.answer] forKey:@"answer"];
        
        [jsonable addObject:dict];
    }
    
    int returnCode = [LLJsonHandler uploadObjects:jsonable action:@"pushccprocedureglobal" session:session url:SEVER_URL];
    
    if(returnCode == 200)
    {
        int synced = 1;
        
        // Upload suncceeded, mark candidates as synced.
        for(LLDbCandidateCaseProcedureGlobal *cand in candCases)
        {
            [cand setSynced:synced];
            
            [[LLSqlHandler shared] saveCandidateCaseProcedureGlobal:cand];
        }
        
        return YES;
    }
    
    return NO;
}

-(BOOL)pullSyncCandidateCaseProcedureGlobalRatingWithSession:(NSString*)session modified:(int64_t)modified
{
    NSInteger respCode = 0;
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullccprocedureglobal" modified:modified session:session url:SEVER_URL responseCode:&respCode];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting cc procedure global");
        
        return NO;
    }
    
    NSData *data = [jsonResponse dataUsingEncoding:NSUTF8StringEncoding];
    
    NSError *e = nil;
    NSArray *jsonArray = [NSJSONSerialization JSONObjectWithData: data options: NSJSONReadingMutableContainers error: &e];
    
    if (!jsonArray)
    {
        NSLog(@"Error parsing operators JSON: %@", e);
        return NO;
    }
    else
    {
        if ([jsonArray count] == 0) {
            // No new cases
            return YES;
        }
        
        LLDbCandidateCaseProcedureGlobal *cas;
        
        for(NSDictionary *item in jsonArray)
        {
            NSNumber *num;
            
            num = [item valueForKey:@"sessionid"];
            int sessionId = [num intValue];
            
            NSString *candidateGuid = [item valueForKey:@"candidateguid"];
            
            num = [item valueForKey:@"operatorid"];
            int operatorId = [num intValue];
            
            num = [item valueForKey:@"caseprocedureid"];
            int caseprocedureid = [num intValue];
            
            num = [item valueForKey:@"ratingindex"];
            int ratingindex = [num intValue];
            
            num = [item valueForKey:@"answer"];
            int answer = [num intValue];
            
            int synced = 1;
            
            
            cas = [[LLDbCandidateCaseProcedureGlobal alloc] initWithSessionId:sessionId candidateGuid:candidateGuid operatorId:operatorId caseProcedureId:caseprocedureid ratingIndex:ratingindex answer:answer synced:synced];
            
            [[LLSqlHandler shared] saveCandidateCaseProcedureGlobal:cas];
        }
        
        return YES;
    }
}

-(BOOL)pushSyncCandidateCaseProcedureOptionWithSession:(NSString *)session
{
    NSMutableArray *candCases = [[LLSqlHandler shared] getOptionsUnsynced];
    
    if([candCases count] == 0)
    {
        return YES;
    }
    
    NSMutableArray *jsonable = [[NSMutableArray alloc] init];
    
    NSMutableDictionary *dict;
    for(LLDbCandidateCaseProcedureOption *cand in candCases)
    {
        dict = [[NSMutableDictionary alloc] init];
        
        [dict setValue:[NSNumber numberWithInt:cand.sessionId] forKey:@"sessionid"];
        [dict setValue:cand.candidateGuid forKey:@"candidateguid"];
        [dict setValue:[NSNumber numberWithInt:cand.operatorId] forKey:@"operatorid"];
        [dict setValue:[NSNumber numberWithInt:cand.caseProcedureId] forKey:@"caseprocedureid"];
        [dict setValue:[NSNumber numberWithInt:cand.optionId] forKey:@"optionid"];
        [dict setValue:[NSNumber numberWithInt:cand.answer] forKey:@"answer"];
        
        [jsonable addObject:dict];
    }
    
    int returnCode = [LLJsonHandler uploadObjects:jsonable action:@"pushccprocedureoption" session:session url:SEVER_URL];
    
    if(returnCode == 200)
    {
        int synced = 1;
        
        // Upload suncceeded, mark candidates as synced.
        for(LLDbCandidateCaseProcedureOption *cand in candCases)
        {
            [cand setSynced:synced];
            
            [[LLSqlHandler shared] saveCandidateCaseProcedureOption:cand];
        }
        
        return YES;
    }
    
    return NO;
}

-(BOOL)pullSyncCandidateCaseProcedureOptionWithSession:(NSString*)session modified:(int64_t)modified
{
    NSInteger respCode = 0;
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullccprocedureoption" modified:modified session:session url:SEVER_URL responseCode:&respCode];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting cc procedure options");
        
        return NO;
    }
    
    NSData *data = [jsonResponse dataUsingEncoding:NSUTF8StringEncoding];
    
    NSError *e = nil;
    NSArray *jsonArray = [NSJSONSerialization JSONObjectWithData: data options: NSJSONReadingMutableContainers error: &e];
    
    if (!jsonArray)
    {
        NSLog(@"Error parsing operators JSON: %@", e);
        return NO;
    }
    else
    {
        if ([jsonArray count] == 0) {
            // No new cases
            return YES;
        }
        
        LLDbCandidateCaseProcedureOption *cas;
        
        for(NSDictionary *item in jsonArray)
        {
            NSNumber *num;
            
            num = [item valueForKey:@"sessionid"];
            int sessionId = [num intValue];
            
            NSString *candidateGuid = [item valueForKey:@"candidateguid"];
            
            num = [item valueForKey:@"operatorid"];
            int operatorId = [num intValue];
            
            num = [item valueForKey:@"caseprocedureid"];
            int caseprocedureid = [num intValue];
            
            num = [item valueForKey:@"optionid"];
            int optionid = [num intValue];
            
            num = [item valueForKey:@"answer"];
            int answer = [num intValue];
            
            int synced = 1;
            
            cas = [[LLDbCandidateCaseProcedureOption alloc] initWithSessionId:sessionId candidateGuid:candidateGuid operatorId:operatorId caseProcedureId:caseprocedureid optionId:optionid answer:answer synced:synced];
            
            [[LLSqlHandler shared] saveCandidateCaseProcedureOption:cas];
        }
        
        return YES;
    }
}


-(BOOL)pushSyncSessionStatesWithSession:(NSString *)session
{
    NSArray *candCases = [[LLSqlHandler shared] getSessionStateUnsynced];
    
    if([candCases count] == 0)
    {
        return YES;
    }
    
    NSMutableArray *jsonable = [[NSMutableArray alloc] init];
    
    NSMutableDictionary *dict;
    for(LLSessionState *cand in candCases)
    {
        dict = [[NSMutableDictionary alloc] init];
        
        [dict setValue:[NSNumber numberWithInt:cand.sessionId] forKey:@"sessionid"];
        [dict setValue:cand.candidateGuid forKey:@"candidateguid"];
        [dict setValue:[NSNumber numberWithInt:cand.operatorId] forKey:@"operatorid"];
        [dict setValue:[NSNumber numberWithLongLong:cand.started] forKey:@"started"];
        [dict setValue:[NSNumber numberWithLongLong:cand.lastacive] forKey:@"lastactive"];
        [dict setValue:[NSNumber numberWithLongLong:cand.finished] forKey:@"finished"];
        
        [jsonable addObject:dict];
    }
    
    int returnCode = [LLJsonHandler uploadObjects:jsonable action:@"pushsessionstates" session:session url:SEVER_URL];
    
    if(returnCode == 200)
    {
        int synced = 1;
        
        // Upload suncceeded, mark candidates as synced.
        for(LLSessionState *cand in candCases)
        {
            [cand setSynced:synced];
            
            [[LLSqlHandler shared] saveSessionState:cand];
        }
        
        return YES;
    }
    
    return NO;
}

-(BOOL)pullSyncSessionStatesWithSession:(NSString*)session modified:(int64_t)modified
{
    NSInteger respCode = 0;
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullsessionstates" modified:modified session:session url:SEVER_URL responseCode:&respCode];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting session state");
        
        return NO;
    }
    
    NSData *data = [jsonResponse dataUsingEncoding:NSUTF8StringEncoding];
    
    NSError *e = nil;
    NSArray *jsonArray = [NSJSONSerialization JSONObjectWithData: data options: NSJSONReadingMutableContainers error: &e];
    
    if (!jsonArray)
    {
        NSLog(@"Error parsing operators JSON: %@", e);
        return NO;
    }
    else
    {
        if ([jsonArray count] == 0) {
            // No new cases
            return YES;
        }
        
        LLSessionState *cas;
        
        for(NSDictionary *item in jsonArray)
        {
            NSNumber *num;
            
            num = [item valueForKey:@"sessionid"];
            int sessionId = [num intValue];
            
            NSString *candidateGuid = [item valueForKey:@"candidateguid"];
            
            num = [item valueForKey:@"operatorid"];
            int operatorId = [num intValue];

            
            num = [item valueForKey:@"started"];
            int64_t started = [num longLongValue];
            
            num = [item valueForKey:@"lastactive"];
            int64_t lastactive = [num longLongValue];
            
            num = [item valueForKey:@"finished"];
            int64_t finished = [num longLongValue];

            int synced = 1;

            
            
            cas = [[LLSessionState alloc] initWithSessionId:sessionId operatorId:operatorId candidateGuid:candidateGuid started:started lastactive:lastactive finished:finished synced:synced];
            
            [[LLSqlHandler shared] saveSessionState:cas];
        }
        
        return YES;
    }
}


-(BOOL)pushSyncCandidateCaseHeadsWithSession:(NSString *)session
{
    NSMutableArray *candCases = [[LLSqlHandler shared] getCandidateCaseHeadsWithOnlyUnSynced:true];
    
    if([candCases count] == 0)
    {
        // No candidates to sync
        return YES;
    }
    
    NSMutableArray *jsonable = [[NSMutableArray alloc] init];
    
    NSMutableDictionary *dict;
    for(LLCandidateCaseHead *cand in candCases)
    {
        dict = [[NSMutableDictionary alloc] init];
        
        [dict setValue:[NSNumber numberWithInt:cand.sessionId] forKey:@"sessionid"];
        [dict setValue:cand.candidateGuid forKey:@"candidateguid"];
        [dict setValue:[NSNumber numberWithInt:cand.operatorId] forKey:@"operatorid"];
        [dict setValue:[NSNumber numberWithInt:cand.caseHeadId] forKey:@"caseheadid"];
        [dict setValue:[NSNumber numberWithInt:cand.ansPosition] forKey:@"ansposition"];
        [dict setValue:[NSNumber numberWithInt:cand.ansStation] forKey:@"ansstation"];
        [dict setValue:[NSNumber numberWithLongLong:cand.modified] forKey:@"modified"];
        [dict setValue:[NSNumber numberWithLongLong:cand.skipped] forKey:@"skipped"];
        
        [jsonable addObject:dict];
    }
    
    int returnCode = [LLJsonHandler uploadObjects:jsonable action:@"pushcchead" session:session url:SEVER_URL];
    
    if(returnCode == 200)
    {
        int synced = 1;
        
        // Upload suncceeded, mark candidates as synced.
        for(LLCandidateCaseHead *cand in candCases)
        {
            [cand setSynced:synced];
            
            [[LLSqlHandler shared] saveCandidateCaseHead:cand];
        }
        
        return YES;
    }
    
    return NO;
}

-(BOOL)pullSyncCandidateCaseHeadsWithSession:(NSString*)session modified:(int64_t)modified
{
    NSInteger respCode = 0;
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pullcchead" modified:modified session:session url:SEVER_URL responseCode:&respCode];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting cc heads");
        
        return NO;
    }
    
    NSData *data = [jsonResponse dataUsingEncoding:NSUTF8StringEncoding];
    
    NSError *e = nil;
    NSArray *jsonArray = [NSJSONSerialization JSONObjectWithData: data options: NSJSONReadingMutableContainers error: &e];
    
    if (!jsonArray)
    {
        NSLog(@"Error parsing operators JSON: %@", e);
        return NO;
    }
    else
    {
        if ([jsonArray count] == 0) {
            // No new cases
            return YES;
        }
        
        LLCandidateCaseHead *cas;
        
        for(NSDictionary *item in jsonArray)
        {
            NSNumber *num;
            
            num = [item valueForKey:@"sessionid"];
            int sessionId = [num intValue];
            
            NSString *candidateGuid = [item valueForKey:@"candidateguid"];
            
            num = [item valueForKey:@"operatorid"];
            int operatorId = [num intValue];
            
            num = [item valueForKey:@"caseheadid"];
            int caseheadid = [num intValue];
            
            num = [item valueForKey:@"ansposition"];
            int ansposition = [num intValue];
            
            num = [item valueForKey:@"ansstation"];
            int ansstation = [num intValue];
            
            num = [item valueForKey:@"modified"];
            int64_t modified = [num longLongValue];
            
            num = [item valueForKey:@"skipped"];
            int skipped = [num intValue];
            
            int synced = 1;
            
            
            cas = [[LLCandidateCaseHead alloc] initWithSessionId:sessionId candidateGuid:candidateGuid operatorId:operatorId caseHeadId:caseheadid ansStation:ansstation ansPosition:ansposition modified:modified synced:synced skipped:skipped];
            
            [[LLSqlHandler shared] saveCandidateCaseHead:cas];
        }
        
        return YES;
    }
}


-(BOOL)pullSyncOperatorsWithSession:(NSString*)session modified:(int64_t)modified
{
    NSInteger respCode = 0;
    NSString *jsonResponse = [LLJsonHandler doHttpRequestWithAction:@"pulloperators" modified:modified session:session url:SEVER_URL responseCode:&respCode];
    
    if([jsonResponse length] == 0)
    {
        NSLog(@"Empty response from server when getting operators");
        
        return NO;
    }
    
    NSData *data = [jsonResponse dataUsingEncoding:NSUTF8StringEncoding];
    
    NSError *e = nil;
    NSArray *jsonArray = [NSJSONSerialization JSONObjectWithData: data options: NSJSONReadingMutableContainers error: &e];
    
    if (!jsonArray) 
    {
        NSLog(@"Error parsing operators JSON: %@", e);
        return NO;
    } 
    else 
    {
        if ([jsonArray count] == 0) {
            // No new cases
            return YES;
        }

        LLOperator *cas;
        
        for(NSDictionary *item in jsonArray) 
        {
            NSNumber *num;
            
            num = [item valueForKey:@"id"];
            int operatorId = [num intValue];
            
            NSString *firstname = [item valueForKey:@"firstname"];
            NSString *lastname = [item valueForKey:@"lastname"];
            
            num = [item valueForKey:@"hospitalid"];
            int hospitalId = [num intValue];

            
            cas = [[LLOperator alloc] initWithOperatorId:operatorId firstname:firstname lastname:lastname hospitalId:hospitalId];
            
            [[LLSqlHandler shared] saveOperator:cas];
        }
        
        return YES;
    }
}

-(BOOL)doPushSync
{
    BOOL success = false;
    
    if([self haveConnection])
    {
        int64_t nowPush = [LLUtil getCurrentTimeInMilliseconds];
        int64_t timeTaken;
        int64_t start = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self pushSyncCandidatesWithSession:[currentUser session] hospitalId:[currentUser hospitalId]];
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Push candidates %lld", timeTaken);
        start = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self pushSyncCandidateCaseHeadsWithSession:[currentUser session]] && success;
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Push candiate case heads %lld", timeTaken);
        start = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self pushSyncCandidateCaseProcedureWithSession:[currentUser session]] && success;
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"CPush candidate case procedure %lld", timeTaken);
        start = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self pushSyncCandidateCaseProcedureOptionWithSession:[currentUser session]] && success;
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Push candidate case procedure option %lld", timeTaken);
        start = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self pushSyncCandidateCaseProcedureGlobalRatingWithSession:[currentUser session]] && success;
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Push candiate case procedure global rating %lld", timeTaken);
        start = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self pushSyncSessionStatesWithSession:[currentUser session]] && success;
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Push session states %lld", timeTaken);
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - nowPush;
        NSLog(@"Push total %lld", timeTaken);
        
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
        
        NSLog(@"Pull syncing time=%lld",nowPull);
        
        int64_t timeTaken;
        int64_t start = [LLUtil getCurrentTimeInMilliseconds];
        
        // Content data
        success = [self pullSyncCaseHeadsWithSession:[currentUser session] modified:lastModified];
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Case head %lld", timeTaken);
        start = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self pullSyncCaseProceduresWithSession:[currentUser session] modified:lastModified] && success;
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Case procedures %lld", timeTaken);
        start = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self pullSyncCaseProcedureOptionsWithSession:[currentUser session] modified:lastModified] && success;
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Case procedures options %lld", timeTaken);
        start = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self pullSyncSessionCasesWithSession:[currentUser session] modified:lastModified] && success;
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Case session cases %lld", timeTaken);
        start = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self pullSyncSessionsWithSession:[currentUser session] modified:lastModified] && success;
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Sessions %lld", timeTaken);
        start = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self pullSyncOperatorsWithSession:[currentUser session] modified:lastModified] && success;
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Operators %lld", timeTaken);
        start = [LLUtil getCurrentTimeInMilliseconds];
        
        // User data
        success = [self pullSyncCandidatesWithSession:[currentUser session] modified:lastModified] && success;
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Candidates %lld", timeTaken);
        start = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self pullSyncCandidateCaseHeadsWithSession:[currentUser session] modified:lastModified] && success;
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Candidate case heads %lld", timeTaken);
        start = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self pullSyncCandidateCaseProcedureWithSession:[currentUser session] modified:lastModified] && success;
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Candiae case procedures %lld", timeTaken);
        start = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self pullSyncCandidateCaseProcedureOptionWithSession:[currentUser session] modified:lastModified] && success;
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Candidate case procedure options %lld", timeTaken);
        start = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self pullSyncCandidateCaseProcedureGlobalRatingWithSession:[currentUser session] modified:lastModified] && success;
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Candidate case procedure global rating %lld", timeTaken);
        start = [LLUtil getCurrentTimeInMilliseconds];
        
        success = [self pullSyncSessionStatesWithSession:[currentUser session] modified:lastModified] && success;
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
        NSLog(@"Session states %lld", timeTaken);
        
        timeTaken = [LLUtil getCurrentTimeInMilliseconds] - nowPull;
        NSLog(@"Total %lld", timeTaken);
        
        if(success)
        {
            [[LLSqlHandler shared] saveLastPull:nowPull];
        }
    }
    
    return success;
}

-(BOOL)haveConnection
{
    NSInteger respCode = 0;
    if (currentUser && [LLJsonHandler doHttpRequestWithValidateSession:currentUser.session url:SEVER_URL responseCode:&respCode])
    {
        return YES;
    }
    
    return NO;
}

-(void)pushSync
{
    if(currentUser)
    {
        dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
            [self doPushSync];
        });
    }
    else
    {
        NSLog(@"Tried to push sync without current user");
    }
}

-(void)syncData
{
    currentUser = [[LLSqlHandler shared] getCurrentUser];
    
    if(currentUser)
    {
        dispatch_sync(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
            [self doPushSync];
            [self doPullSync];
        });
        
        NSLog(@"Data synced");
    }
}

-(void)asyncData
{
    currentUser = [[LLSqlHandler shared] getCurrentUser];
    
    if(currentUser)
    {
        dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
            [self doPushSync];
            [self doPullSync];
            
            NSLog(@"Data asynced");
        });
    }
}

-(void)asyncDataWithCallback:(void (^)(void))callback
{
    currentUser = [[LLSqlHandler shared] getCurrentUser];
    
    if(currentUser)
    {
        dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
            [self doPushSync];
            [self doPullSync];
            callback();
            
            NSLog(@"Data asynced");
        });
    }
}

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

    }
    
    return self;
}

- (void)dealloc {
}

@end
