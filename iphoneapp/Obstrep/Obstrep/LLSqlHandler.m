//
//  LLSqlHandler.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-12.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import <sqlite3.h>

#import "LLSqlHandler.h"
#import "LLCaseHead.h"
#import "LLCandidate.h"
#import "LLCandidateCaseHead.h"
#import "LLCurrentUser.h"
#import "LLOperator.h"
#import "LLDbSessionCase.h"
#import "LLCaseProcedure.h"
#import "LLSessionState.h"
#import "LLCandidateCaseProcedure.h"
#import "LLDbCandidateCaseProcedure.h"
#import "LLDbCandidateCaseProcedureGlobal.h"
#import "LLDbCandidateCaseProcedureOption.h"
#import "LLDbCaseProcedure.h"
#import "LLDbCaseProcedureOption.h"
#import "LLUtil.h"
#import "LLDbSession.h"

@implementation LLSqlHandler


-(NSArray*)getCasesForSessionId:(unsigned int)sessionId
{
    NSMutableArray *cases = [[NSMutableArray alloc] init];
    NSArray *scases  = [self getSessionCasesForSessionId:sessionId];

    for (LLDbSessionCase *scase in scases)
    {
        id<LLCase> cas;
        
        if(scase.caseType == 0)
        {
            cas = [self getCaseHeadForId:scase.caseId index:[cases count]];
            
            if(cas != nil)
            {
                [cases addObject:cas];
            }
            else
            {
                NSLog(@"Did not find CaseHead for caseid = %i", scase.caseId);
            }
        }
        else if(scase.caseType == 1)
        {
            cas = [self getCaseProcedureForId:scase.caseId index:[cases count]];
            
            if(cas != nil)
            {
                [cases addObject:cas];
            }
            else
            {
                NSLog(@"Did not find CaseProcedure for caseid = %i", scase.caseId);
            }
        }
        else
        {
            NSLog(@"Wrong case type for caseid = %i", scase.caseId);
        }
    }
    
    return cases;
}

/*
 * Private helper
 */
-(NSArray*)getSessionCasesForSessionId:(unsigned int)sessionId
{
	NSMutableArray *cases = [[NSMutableArray alloc] init];
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select session_id, case_id, casetype, cindex from SessionCase where session_id = ? order by cindex;";
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(compiledStatement, 1, sessionId);
        
        // Loop through the results and add them to the feeds array
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            int sessionId = sqlite3_column_int(compiledStatement, 0);
            int caseId = sqlite3_column_int(compiledStatement, 1);
            int caseType = sqlite3_column_int(compiledStatement, 2);
            int cindex = sqlite3_column_int(compiledStatement, 3);
                        
            LLDbSessionCase *quest = [[LLDbSessionCase alloc] initWithId:sessionId caseId:caseId caseType:caseType cindex:cindex];
            
            [cases addObject:quest];
        }
    }
    else
    {
        NSLog(@"Database error when getSessionCasesForSessionId: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return cases;
}

-(void)saveSessionCase:(LLDbSessionCase*)cas
{
    [self saveSessionCases:[NSMutableArray arrayWithObjects:cas, nil]];
}

-(void)saveSessionCases:(NSMutableArray*)cases
{
    if([cases count] < 1)
    {
        NSLog(@"No session cases");
        return;
    }
    
    char* errorMessage;
    sqlite3_exec(database, "BEGIN TRANSACTION", NULL, NULL, &errorMessage);
    
    sqlite3_stmt *stmt=nil;
    
    NSString *sql = @"INSERT OR REPLACE INTO SessionCase(session_id,case_id,casetype,cindex) VALUES(?,?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        for (LLDbSessionCase *cas in cases)
        {
            sqlite3_bind_int(stmt, 1, cas.sessionId);
            sqlite3_bind_int(stmt, 2, cas.caseId);
            sqlite3_bind_int(stmt, 3, cas.caseType);
            sqlite3_bind_int(stmt, 4, cas.cindex);
            
            if (sqlite3_step(stmt) == SQLITE_DONE) {
            }
            else {
                NSLog(@"could not insert: %s\n", sqlite3_errmsg(database));
            }
            
            sqlite3_reset(stmt);
        }
    }
    else
    {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_exec(database, "COMMIT TRANSACTION", NULL, NULL, &errorMessage);
    sqlite3_finalize(stmt);
}


-(void)saveCaseHead:(LLCaseHead*)cas
{
    [self saveCaseHeads:[NSMutableArray arrayWithObjects:cas, nil]];
}


-(void)saveCaseHeads:(NSMutableArray*)cases
{
    if([cases count] < 1)
    {
        NSLog(@"No case heads");
        return;
    }
    
    char* errorMessage;
    sqlite3_exec(database, "BEGIN TRANSACTION", NULL, NULL, &errorMessage);
    
    sqlite3_stmt *stmt=nil;
    
    NSString *sql = @"INSERT OR REPLACE INTO CaseHead(casehead_id, fixPosition, fixStation, description) VALUES(?,?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        for (LLCaseHead *cas in cases)
        {
            sqlite3_bind_int(stmt, 1, cas.caseId);
            sqlite3_bind_int(stmt, 2, cas.fixPosition);
            sqlite3_bind_int(stmt, 3, cas.fixStation);
            sqlite3_bind_text(stmt, 4, [cas.description UTF8String], -1, SQLITE_TRANSIENT);
            
            if (sqlite3_step(stmt) == SQLITE_DONE) {
            }
            else {
                NSLog(@"could not insert: %s\n", sqlite3_errmsg(database));
            }
            sqlite3_reset(stmt);
        }
    }
    else
    {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_exec(database, "COMMIT TRANSACTION", NULL, NULL, &errorMessage);
    sqlite3_finalize(stmt);
}


-(void)saveCaseProcedure:(LLDbCaseProcedure*)cas
{
    [self saveCaseProcedures:[NSMutableArray arrayWithObjects:cas, nil]];
}

-(void)saveCaseProcedures:(NSMutableArray*)cases
{
    if([cases count] < 1)
    {
        NSLog(@"No case orocedures");
        return;
    }
    
    char* errorMessage;
    sqlite3_exec(database, "BEGIN TRANSACTION", NULL, NULL, &errorMessage);

    
    sqlite3_stmt *stmt=nil;
    
    //insert
    NSString *sql = @"INSERT OR REPLACE INTO CaseProcedure(caseprocedure_id, description, globalrating_id) VALUES(?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        for (LLDbCaseProcedure *cas in cases)
        {
            sqlite3_bind_int(stmt, 1, cas.caseProcedureId);
            sqlite3_bind_text(stmt, 2, [cas.description UTF8String], -1, SQLITE_TRANSIENT);
            sqlite3_bind_int(stmt, 3, cas.globalRatingId);
        
            if (sqlite3_step(stmt) == SQLITE_DONE) {
            }
            else
            {
                NSLog(@"could not insert: %s\n", sqlite3_errmsg(database));
            }
            
            sqlite3_reset(stmt);
        }
    }
    else
    {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_exec(database, "COMMIT TRANSACTION", NULL, NULL, &errorMessage);
    sqlite3_finalize(stmt);
}

-(void)saveCaseProcedureOption:(LLDbCaseProcedureOption*)cas
{
    [self saveCaseProcedureOptions:[NSMutableArray arrayWithObjects:cas, nil]];
}

-(void)saveCaseProcedureOptions:(NSMutableArray*)opts;
{
    if([opts count] < 1)
    {
        NSLog(@"No case procedure options");
        return;
    }
    
    char* errorMessage;
    sqlite3_exec(database, "BEGIN TRANSACTION", NULL, NULL, &errorMessage);
    
    sqlite3_stmt *stmt=nil;
    
    NSString *sql = @"INSERT OR REPLACE INTO CaseProcedureOption(caseprocedure_id, option_id, otext, sub_id) VALUES(?1,?2,?3,?4)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        for (LLDbCaseProcedureOption *cas in opts)
        {
            sqlite3_bind_int(stmt, 1, cas.caseProcedureId);
            sqlite3_bind_int(stmt, 2, cas.optionId);
            sqlite3_bind_text(stmt, 3, [cas.otext UTF8String], -1, SQLITE_TRANSIENT);
            sqlite3_bind_int(stmt, 4, cas.subId);
            
            if (sqlite3_step(stmt) == SQLITE_DONE) {
            }
            else {
                NSLog(@"could not insert: %s\n", sqlite3_errmsg(database));
            }
            
            sqlite3_reset(stmt);
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_exec(database, "COMMIT TRANSACTION", NULL, NULL, &errorMessage);
    sqlite3_finalize(stmt);
}

/*
 * Private helper
 */
-(LLCaseHead*)getCaseHeadForId:(int)caseId index:(int)index
{
	// Init the animals Array
	LLCaseHead *cas = nil;
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select casehead_id, fixPosition, fixStation, description from CaseHead where casehead_id = ?";
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(compiledStatement, 1, caseId);
        
        // Loop through the results and add them to the feeds array
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            int caseId = sqlite3_column_int(compiledStatement, 0);
            int fixPosition = sqlite3_column_int(compiledStatement, 1);
            int fixStation = sqlite3_column_int(compiledStatement, 2);
            NSString *desc = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 3)];
            
            NSString *fixedLines = [desc stringByReplacingOccurrencesOfString:@"\\n" withString:@"\n"];
            
            // Create a new animal object with the data from the database
            cas = [[LLCaseHead alloc] initWithId:caseId fixStation:fixStation fixPosition:fixPosition description:fixedLines index:index];
        }
    }
    else
    {
        NSLog(@"Database error when getCases: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return cas;
}

/*
 * Private helper
 */
-(NSArray*)getCaseProcedureOptionsForId:(unsigned int)caseId
{
    NSMutableArray *options = [[NSMutableArray alloc] init];
    LLDbCaseProcedureOption *cas;
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select option_id, otext, sub_id from CaseProcedureOption where caseprocedure_id = ? order by option_id, sub_id;";
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(compiledStatement, 1, caseId);
        
        // Loop through the results and add them to the feeds array
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            int optionId = sqlite3_column_int(compiledStatement, 0);
            NSString *optionText = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 1)];
         
            int subId = sqlite3_column_int(compiledStatement, 2);
            
            NSString *fixedLines = [optionText stringByReplacingOccurrencesOfString:@"\\n" withString:@"\n"];
            
            cas = [[LLDbCaseProcedureOption alloc] initWithCaseProcedureId:caseId optionId:optionId subId:subId otext:fixedLines];

            
            [options addObject:cas];
        }
    }
    else
    {
        NSLog(@"Database error when getCaseProcedureOptionsForId: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return options;
}

/*
 * Private helper
 */
-(LLCaseProcedure*)getCaseProcedureForId:(int)caseId index:(int)index
{
	// Init the animals Array
	LLCaseProcedure *cas = nil;
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select caseprocedure_id, description, globalrating_id from CaseProcedure where caseprocedure_id = ?";
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(compiledStatement, 1, caseId);
        
        // Loop through the results and add them to the feeds array
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            int caseId = sqlite3_column_int(compiledStatement, 0);
            NSString *desc = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 1)];
            int globalRatingId = sqlite3_column_int(compiledStatement, 2);
            
            NSString *fixedLines = [desc stringByReplacingOccurrencesOfString:@"\\n" withString:@"\n"];
            
            NSArray *options = [self getCaseProcedureOptionsForId:caseId];
            
            // Create a new animal object with the data from the database
            cas = [[LLCaseProcedure alloc] initWithId:caseId description:fixedLines options:options index:index globalRatingId:globalRatingId];
        }
    }
    else
    {
        NSLog(@"Database error when getCases: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return cas;
}

/*
 * Build the session table with available sessions
 */
-(void)saveSession:(LLDbSession *)session
{
    [self saveSessions:[NSMutableArray arrayWithObjects:session, nil]];}


-(void)saveSessions:(NSMutableArray *)sessions
{
    if([sessions count] < 1)
    {
        NSLog(@"No sessions");
        return;
    }
    
    char* errorMessage;
    sqlite3_exec(database, "BEGIN TRANSACTION", NULL, NULL, &errorMessage);
    
    sqlite3_stmt *stmt=nil;
    
    NSString *sql = @"INSERT OR REPLACE INTO Session(session_id, cindex) VALUES(?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        for (LLDbSession *session in sessions)
        {
            sqlite3_bind_int(stmt, 1, session.sessionId);
            sqlite3_bind_int(stmt, 2, session.cindex);
            
            if (sqlite3_step(stmt) == SQLITE_DONE) {
            }
            else {
                NSLog(@"could not insert: %s\n", sqlite3_errmsg(database));
            }
            
            sqlite3_reset(stmt);
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_exec(database, "COMMIT TRANSACTION", NULL, NULL, &errorMessage);
    sqlite3_finalize(stmt);
}

/**
 * Gets the next session id of those not yet taken by the candidate (regardles of the operator)
 */
-(int)getNextSessionIdForCandidate:(NSString*)candidateGuid
{
	int quizId = -1;
    
    const char *sqlStatement = "select session_id from Session where session_id not in (select session_id from SessionState where candidate_guid = ?) order by cindex limit 1";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_text(compiledStatement, 1, [candidateGuid UTF8String], -1, SQLITE_TRANSIENT);
        
        if(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            quizId= sqlite3_column_int(compiledStatement, 0);
        }
    }
    else
    {
        NSLog(@"Database error when getAvailableQuizzesForUserGuid: %s", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(compiledStatement);
    
    return quizId;
}

-(int)getCindexForSessionId:(int)sessionId
{
    int cindex = -1;
    
    const char *sqlStatement = "select cindex from Session where session_id = ?";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(compiledStatement, 1, sessionId);
        
        if(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            cindex = sqlite3_column_int(compiledStatement, 0);
        }
    }
    else
    {
        NSLog(@"Database error when getCindexForSessionId: %s", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(compiledStatement);
    
    return cindex;
}

-(NSArray*)getSessionStatesForOperatorId:(int)operatorId candidateGuid:(NSString*)candidateGuid onlyOpen:(BOOL)onlyOpen
{
	NSMutableArray *states = [[NSMutableArray alloc] init];
    
    const char *sqlStatement;
    
    if(onlyOpen)
    {
        sqlStatement = "select session_id, started, lastactive, finished, synced from SessionState where operator_id = ? and candidate_guid = ? and finished = 0 order by started desc";
    }
    else
    {
        sqlStatement = "select session_id, started, lastactive, finished, synced from SessionState where operator_id = ? and candidate_guid = ? order by started desc";
    }
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(compiledStatement, 1, operatorId);
        sqlite3_bind_text(compiledStatement, 2, [candidateGuid UTF8String], -1, SQLITE_TRANSIENT);

        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            int sessionId = sqlite3_column_int(compiledStatement, 0);
            int64_t started = sqlite3_column_int64(compiledStatement, 1);
            int64_t lastactive = sqlite3_column_int64(compiledStatement, 2);
            int64_t finished = sqlite3_column_int64(compiledStatement, 3);
            int synced = sqlite3_column_int(compiledStatement, 4);
 
            LLSessionState *cas = [[LLSessionState alloc] initWithSessionId:sessionId operatorId:operatorId candidateGuid:candidateGuid started:started lastactive:lastactive finished:finished synced:synced];
            
            [states addObject:cas];
        }
    }
    else
    {
        NSLog(@"Database error when getSessionStatesForOperatorId: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return states;
}

-(void)saveSessionState:(LLSessionState*)state
{
    sqlite3_stmt *stmt=nil;
    
    //insert
    NSString *sql = @"INSERT OR REPLACE INTO SessionState(session_id,operator_id,candidate_guid,started,lastactive,finished,synced) VALUES(?,?,?,?,?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(stmt, 1, state.sessionId);
        sqlite3_bind_int(stmt, 2, state.operatorId);
        sqlite3_bind_text(stmt, 3, [state.candidateGuid UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int64(stmt, 4, state.started);
        sqlite3_bind_int64(stmt, 5, state.lastacive);
        sqlite3_bind_int64(stmt, 6, state.finished);
        sqlite3_bind_int(stmt, 7, state.synced);
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"could not insert: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}

-(NSArray*)getSessionStateUnsynced
{    
    NSMutableArray *states = [[NSMutableArray alloc] init];
    
    const char *sqlStatement = "select session_id,operator_id,candidate_guid,started,lastactive,finished,synced from SessionState where synced = 0";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            int sessionId = sqlite3_column_int(compiledStatement, 0);
            int operatorId = sqlite3_column_int(compiledStatement, 1);
            NSString *candidateGuid = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 2)];
            int64_t started = sqlite3_column_int64(compiledStatement, 3);
            int64_t lastactive = sqlite3_column_int64(compiledStatement, 4);
            int64_t finished = sqlite3_column_int64(compiledStatement, 5);
            int synced = sqlite3_column_int(compiledStatement, 6);
            
            LLSessionState *cas = [[LLSessionState alloc] initWithSessionId:sessionId operatorId:operatorId candidateGuid:candidateGuid started:started lastactive:lastactive finished:finished synced:synced];
            
            [states addObject:cas];
        }
    }
    else
    {
        NSLog(@"Database error when getSessionStatesForOperatorId: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return states;
}


-(LLCurrentUser*)getCurrentUser;
{
    // Init the animals Array
	LLCurrentUser *curr = nil;
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select operator_id, hospital_id, session, persistent from CurrentUser";

    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK) 
    {
        // Loop through the results and add them to the feeds array
        while(sqlite3_step(compiledStatement) == SQLITE_ROW) 
        {
            int operatorId = sqlite3_column_int(compiledStatement, 0);
            int hospitalId = sqlite3_column_int(compiledStatement, 1);
            NSString *session = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 2)];
            int persistent = sqlite3_column_int(compiledStatement, 3);
            
            // Create a new animal object with the data from the database
            curr = [[LLCurrentUser alloc] initWithOperatorId:operatorId hospitalId:hospitalId session:session persistent:persistent];            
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

    NSString *sql = @"INSERT OR REPLACE INTO CurrentUser(forceone, operator_id, hospital_id, session, persistent) VALUES(?,?,?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK) 
    {
        sqlite3_bind_int(stmt, 1, 1);
        sqlite3_bind_int(stmt, 2, currentUser.operatorId);
        sqlite3_bind_int(stmt, 3, currentUser.hospitalId);
        sqlite3_bind_text(stmt, 4, [currentUser.session UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int(stmt, 5, currentUser.persistent);
        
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

-(void)updateCandidateLastActiveWithGuid:(NSString*)guid
{
    sqlite3_stmt *stmt=nil;
    
  
    //insert
    NSString *sql = @"UPDATE Candidate set lastactive = ?, synced = 0 where candidate_guid = ?";
    
    int64_t now = [LLUtil getCurrentTimeInMilliseconds];
    
    NSLog(@"Candidate last active = %lli", now);
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int64(stmt, 1, now);
        sqlite3_bind_text(stmt, 2, [guid UTF8String], -1, SQLITE_TRANSIENT);
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"could not insert: %s\n", sqlite3_errmsg(database));
        }
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}

-(void)saveCandidate:(LLCandidate *)candidate
{
    [self saveCandidates:[NSMutableArray arrayWithObjects:candidate, nil]];
}

-(void)saveCandidates:(NSMutableArray *)candidates
{
    if([candidates count] < 1)
    {
        NSLog(@"No candidates");
        return;
    }
    
    char* errorMessage;
    sqlite3_exec(database, "BEGIN TRANSACTION", NULL, NULL, &errorMessage);
    
    sqlite3_stmt *stmt=nil;
    
    NSString *sql = @"INSERT OR REPLACE INTO Candidate(candidate_guid, firstname, lastname, hospital_id, lastactive, synced) VALUES(?,?,?,?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK) 
    {
        for (LLCandidate *candidate in candidates)
        {
            sqlite3_bind_text(stmt, 1, [candidate.guid UTF8String], -1, SQLITE_TRANSIENT);
            sqlite3_bind_text(stmt, 2, [candidate.firstname UTF8String], -1, SQLITE_TRANSIENT);
            sqlite3_bind_text(stmt, 3, [candidate.lastname UTF8String], -1, SQLITE_TRANSIENT);
            sqlite3_bind_int(stmt, 4, candidate.hospitalId);
            sqlite3_bind_int64(stmt, 5, candidate.lastActive);
            sqlite3_bind_int(stmt, 6, candidate.synced);
            
            if (sqlite3_step(stmt) == SQLITE_DONE) {
            }
            else {
                NSLog(@"could not insert: %s\n", sqlite3_errmsg(database));
            }
            
            sqlite3_reset(stmt);
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_exec(database, "COMMIT TRANSACTION", NULL, NULL, &errorMessage);
    sqlite3_finalize(stmt);
}

-(NSMutableArray*)getCandidatesWithOnlyUnSynced:(BOOL)onlyUnSynced hospitalId:(int)hospitalId
{    
	NSMutableArray *candidates = [[NSMutableArray alloc] init];
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement;
    
    if (onlyUnSynced) {
        sqlStatement = "select candidate_guid, firstname, lastname, hospital_id, lastactive, synced from Candidate where synced = 0 and hospital_id = ?";
    }
    else {
        sqlStatement = "select candidate_guid, firstname, lastname, hospital_id, lastactive, synced from Candidate where hospital_id = ?";
    }
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK) 
    {
        sqlite3_bind_int(compiledStatement, 1, hospitalId);
        
        // Loop through the results and add them to the feeds array
        while(sqlite3_step(compiledStatement) == SQLITE_ROW) 
        {
            NSString *guid = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 0)];
            NSString *firstname = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 1)];
            NSString *lastname = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 2)];
            int hospitalId = sqlite3_column_int(compiledStatement, 3);
            int64_t lastactive = sqlite3_column_int64(compiledStatement, 4);
            int synced = sqlite3_column_int(compiledStatement, 5);
            
            // Create a new animal object with the data from the database
            LLCandidate *cand = [[LLCandidate alloc] initWithFirstname:firstname lastname:lastname guid:guid hospitalId:hospitalId synced:synced lastActive:lastactive];
            
            // Add the animal object to the animals Array
            [candidates addObject:cand];
            
        }
    }
    else
    {
        NSLog(@"Database error when getCandidatesWithOnlyUnSynced: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return candidates;
}

-(LLCandidateCaseHead*)getCandidateCaseHeadWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId caseHeadId:(int)caseHeadId
{
	LLCandidateCaseHead *candCase = nil;
    
    const char *sqlStatement;
    
    sqlStatement = "select ansstation, ansposition, synced, modified, skipped from CandidateCaseHead where session_id = ? and candidate_guid = ? and operator_id = ? and casehead_id = ?";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(compiledStatement, 1, sessionId);
        sqlite3_bind_text(compiledStatement, 2, [candidateGuid UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int(compiledStatement, 3, operatorId);
        sqlite3_bind_int(compiledStatement, 4, caseHeadId);
        
        if(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            int ansStation = sqlite3_column_int(compiledStatement, 0);
            int ansPosition = sqlite3_column_int(compiledStatement, 1);
            int synced = sqlite3_column_int(compiledStatement, 2);
            int64_t modifed = sqlite3_column_int64(compiledStatement, 3);
            int skipped = sqlite3_column_int(compiledStatement, 4);
            
            candCase = [[LLCandidateCaseHead alloc] initWithSessionId:sessionId candidateGuid:candidateGuid operatorId:operatorId caseHeadId:caseHeadId ansStation:ansStation ansPosition:ansPosition modified:modifed synced:synced skipped:skipped];
            
            NSLog(@"Got casehead: %@",candCase);
        }
    }
    else
    {
        NSLog(@"Database error when getCandidateCaseHeadWithSessionId: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return candCase;
}

-(LLCandidateCaseProcedure*)getCandidateCaseProcedureWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId caseProcedureId:(int)caseProcedureId
{
	LLCandidateCaseProcedure *candCase = nil;
    
    const char *sqlStatement;
    
    sqlStatement = "select skipped from CandidateCaseProcedure where session_id = ? and candidate_guid = ? and operator_id = ? and caseprocedure_id = ?";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(compiledStatement, 1, sessionId);
        sqlite3_bind_text(compiledStatement, 2, [candidateGuid UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int(compiledStatement, 3, operatorId);
        sqlite3_bind_int(compiledStatement, 4, caseProcedureId);
        
        if(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            int skipped = sqlite3_column_int(compiledStatement, 0);
            
            NSMutableArray *globalRating = [self getGlobalRatingWithSessionId:sessionId candidateGuid:candidateGuid opeartorId:operatorId caseProcedureId:caseProcedureId];
            NSMutableArray *options = [self getOptionsWithSessionId:sessionId candidateGuid:candidateGuid opeartorId:operatorId caseProcedureId:caseProcedureId];
            
            candCase = [[LLCandidateCaseProcedure alloc] initWithGlobalRating:globalRating options:options skipped:skipped];
        }
    }
    else
    {
        NSLog(@"Database error when getCandidateCaseHeadWithSessionId: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return candCase;
}

-(NSArray*)getCandidateCaseProcedureUnsynced
{
	NSMutableArray *candCases = [[NSMutableArray alloc] init];
    
    const char *sqlStatement;
    
    sqlStatement = "select session_id,candidate_guid,operator_id,caseprocedure_id,synced,modified,skipped from CandidateCaseProcedure where synced = 0";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            int sessionId = sqlite3_column_int(compiledStatement, 0);
            NSString *guid = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 1)];
            int operatorId = sqlite3_column_int(compiledStatement, 2);
            int caseId = sqlite3_column_int(compiledStatement, 3);
            int synced = sqlite3_column_int(compiledStatement, 4);
            int64_t modifed = sqlite3_column_int64(compiledStatement, 5);
            int skipped = sqlite3_column_int(compiledStatement, 6);
            
            LLDbCandidateCaseProcedure *prod = [[LLDbCandidateCaseProcedure alloc] initWithSessionId:sessionId candidateGuid:guid operatorId:operatorId caseProcedureId:caseId modified:modifed synced:synced skipped:skipped];
            
            [candCases addObject:prod];
        }
    }
    else
    {
        NSLog(@"Database error when getCandidateCaseHeadWithSessionId: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return candCases;
}

-(NSMutableArray*)getGlobalRatingWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId caseProcedureId:(int)caseProcedureId
{
    NSMutableArray *globals = [[NSMutableArray alloc] initWithCapacity:5];
    const char *sqlStatement;
    
    sqlStatement = "select answer from CandidateCaseProcedureGlobal where session_id = ? and candidate_guid = ? and operator_id = ? and caseprocedure_id = ? order by ratingindex";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(compiledStatement, 1, sessionId);
        sqlite3_bind_text(compiledStatement, 2, [candidateGuid UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int(compiledStatement, 3, operatorId);
        sqlite3_bind_int(compiledStatement, 4, caseProcedureId);
        
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            int answer = sqlite3_column_int(compiledStatement, 0);
            
            [globals addObject:[NSNumber numberWithInt:answer]];
        }
    }
    else
    {
        NSLog(@"Database error when getCandidateCaseHeadWithSessionId: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return globals;
}

-(NSMutableArray*)getGlobalRatingUnsynced
{
    NSMutableArray *globals = [[NSMutableArray alloc] initWithCapacity:5];
    const char *sqlStatement;
    
    sqlStatement = "select session_id,candidate_guid,operator_id,caseprocedure_id,ratingindex,answer,synced from CandidateCaseProcedureGlobal where synced = 0";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            int sessionId = sqlite3_column_int(compiledStatement, 0);
            NSString *guid = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 1)];
            int operatorId = sqlite3_column_int(compiledStatement, 2);
            int caseId = sqlite3_column_int(compiledStatement, 3);
            int ratingIndex = sqlite3_column_int(compiledStatement, 4);
            int answer = sqlite3_column_int(compiledStatement, 5);
            int synced = sqlite3_column_int(compiledStatement, 6);
            
            LLDbCandidateCaseProcedureGlobal *glob = [[LLDbCandidateCaseProcedureGlobal alloc] initWithSessionId:sessionId candidateGuid:guid operatorId:operatorId caseProcedureId:caseId ratingIndex:ratingIndex answer:answer synced:synced];
            
            [globals addObject:glob];
        }
    }
    else
    {
        NSLog(@"Database error when getCandidateCaseHeadWithSessionId: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return globals;
}

-(void)saveCandidateCaseProcedure:(LLDbCandidateCaseProcedure *)candCase
{
    sqlite3_stmt *stmt=nil;
    
    NSString *sql = @"INSERT OR REPLACE INTO CandidateCaseProcedure(session_id, candidate_guid, operator_id, caseprocedure_id, synced, modified, skipped) VALUES(?,?,?,?,?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(stmt, 1, candCase.sessionId);
        sqlite3_bind_text(stmt, 2, [candCase.candidateGuid UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int(stmt, 3, candCase.operatorId);
        sqlite3_bind_int(stmt, 4, candCase.caseProcedureId);
        sqlite3_bind_int(stmt, 5, candCase.synced);
        sqlite3_bind_int64(stmt, 6, candCase.modified);
        sqlite3_bind_int64(stmt, 7, candCase.skipped);
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"could not insert: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}

-(void)saveCandidateCaseProcedureGlobal:(LLDbCandidateCaseProcedureGlobal *)candCase
{
    sqlite3_stmt *stmt=nil;
    
    NSString *sql = @"INSERT OR REPLACE INTO CandidateCaseProcedureGlobal(session_id, candidate_guid, operator_id, caseprocedure_id, ratingindex, answer, synced) VALUES(?,?,?,?,?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(stmt, 1, candCase.sessionId);
        sqlite3_bind_text(stmt, 2, [candCase.candidateGuid UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int(stmt, 3, candCase.operatorId);
        sqlite3_bind_int(stmt, 4, candCase.caseProcedureId);
        sqlite3_bind_int64(stmt, 5, candCase.ratingIndex);
        sqlite3_bind_int64(stmt, 6, candCase.answer);
        sqlite3_bind_int(stmt, 7, candCase.synced);
        
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"could not insert: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}

-(void)saveCandidateCaseProcedureOption:(LLDbCandidateCaseProcedureOption *)candCase
{
    sqlite3_stmt *stmt=nil;
    
    NSString *sql = @"INSERT OR REPLACE INTO CandidateCaseProcedureOption(session_id, candidate_guid, operator_id, caseprocedure_id, option_id, answer, synced) VALUES(?,?,?,?,?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(stmt, 1, candCase.sessionId);
        sqlite3_bind_text(stmt, 2, [candCase.candidateGuid UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int(stmt, 3, candCase.operatorId);
        sqlite3_bind_int(stmt, 4, candCase.caseProcedureId);
        sqlite3_bind_int64(stmt, 5, candCase.optionId);
        sqlite3_bind_int64(stmt, 6, candCase.answer);
        sqlite3_bind_int(stmt, 7, candCase.synced);
        
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"could not insert: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}

-(NSMutableArray*)getOptionsUnsynced
{
    NSMutableArray *globals = [[NSMutableArray alloc] initWithCapacity:5];
    const char *sqlStatement;
    
    sqlStatement = "select session_id,candidate_guid,operator_id,caseprocedure_id,option_id,answer,synced from CandidateCaseProcedureOption where synced = 0";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            int sessionId = sqlite3_column_int(compiledStatement, 0);
            NSString *guid = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 1)];
            int operatorId = sqlite3_column_int(compiledStatement, 2);
            int caseId = sqlite3_column_int(compiledStatement, 3);
            int ratingIndex = sqlite3_column_int(compiledStatement, 4);
            int answer = sqlite3_column_int(compiledStatement, 5);
            int synced = sqlite3_column_int(compiledStatement, 6);
            
            LLDbCandidateCaseProcedureOption *glob = [[LLDbCandidateCaseProcedureOption alloc] initWithSessionId:sessionId candidateGuid:guid operatorId:operatorId caseProcedureId:caseId optionId:ratingIndex answer:answer synced:synced];
            
            [globals addObject:glob];
        }
    }
    else
    {
        NSLog(@"Database error when getCandidateCaseHeadWithSessionId: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return globals;
}


-(NSMutableArray*)getOptionsWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId caseProcedureId:(int)caseProcedureId
{
    NSMutableArray *globals = [[NSMutableArray alloc] initWithCapacity:5];
    const char *sqlStatement;
    
    sqlStatement = "select answer from CandidateCaseProcedureOption where session_id = ? and candidate_guid = ? and operator_id = ? and caseprocedure_id = ? order by option_id";
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int(compiledStatement, 1, sessionId);
        sqlite3_bind_text(compiledStatement, 2, [candidateGuid UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int(compiledStatement, 3, operatorId);
        sqlite3_bind_int(compiledStatement, 4, caseProcedureId);
        
        while(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            int answer = sqlite3_column_int(compiledStatement, 0);
            
            [globals addObject:[NSNumber numberWithInt:answer]];
        }
    }
    else
    {
        NSLog(@"Database error when getCandidateCaseHeadWithSessionId: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return globals;
}

-(NSMutableArray*)getCandidateCaseHeadsWithOnlyUnSynced:(BOOL)onlyUnSynced
{
	NSMutableArray *candCases = [[NSMutableArray alloc] init];
    
    const char *sqlStatement;
    
    if (onlyUnSynced) {
        sqlStatement = "select session_id, candidate_guid, operator_id, casehead_id, ansstation, ansposition, synced, modified, skipped from CandidateCaseHead where synced = 0";
    }
    else {
        sqlStatement = "select session_id, candidate_guid, operator_id, casehead_id, ansstation, ansposition, synced, modified, skipped from CandidateCaseHead";
    }
    
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK) 
    {
        // Loop through the results and add them to the feeds array
        while(sqlite3_step(compiledStatement) == SQLITE_ROW) 
        {
            int sessionId = sqlite3_column_int(compiledStatement, 0);
            NSString *candGuid = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 1)];
            int operatorId = sqlite3_column_int(compiledStatement, 2);
            int caseId = sqlite3_column_int(compiledStatement, 3);
            int ansStation = sqlite3_column_int(compiledStatement, 4);
            int ansPosition = sqlite3_column_int(compiledStatement, 5);
            int synced = sqlite3_column_int(compiledStatement, 6);
            int64_t modifed = sqlite3_column_int64(compiledStatement, 7);
            int skipped = sqlite3_column_int(compiledStatement, 8);
            
            LLCandidateCaseHead *candCase = [[LLCandidateCaseHead alloc] initWithSessionId:sessionId candidateGuid:candGuid operatorId:operatorId caseHeadId:caseId ansStation:ansStation ansPosition:ansPosition modified:modifed synced:synced skipped:skipped];
            
            [candCases addObject:candCase];
        }
    }
    else
    {
        NSLog(@"Database error when getCandidateCaseHeadsWithOnlyUnSynced: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return candCases;
}

-(void)saveCandidateCaseHead:(LLCandidateCaseHead *)candCase
{
    sqlite3_stmt *stmt=nil;
    
    NSString *sql = @"INSERT OR REPLACE INTO CandidateCaseHead(session_id, candidate_guid, operator_id, casehead_id, ansstation, ansposition, synced, modified, skipped) VALUES(?,?,?,?,?,?,?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK) 
    {
        sqlite3_bind_int(stmt, 1, candCase.sessionId);
        sqlite3_bind_text(stmt, 2, [candCase.candidateGuid UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int(stmt, 3, candCase.operatorId);
        sqlite3_bind_int(stmt, 4, candCase.caseHeadId);
        sqlite3_bind_int(stmt, 5, candCase.ansStation);
        sqlite3_bind_int(stmt, 6, candCase.ansPosition);
        sqlite3_bind_int(stmt, 7, candCase.synced);
        sqlite3_bind_int64(stmt, 8, candCase.modified);
        sqlite3_bind_int64(stmt, 9, candCase.skipped);
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"could not insert: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}

-(NSMutableDictionary*)getOperatorsForHospitalId:(int)hospitalId
{
	// Init the animals Array
	NSMutableDictionary *cases = [[NSMutableDictionary alloc] init];
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select operator_id, firstname, lastname, hospital_id from Operator where hospital_id = ?";
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK) 
    {
        sqlite3_bind_int(compiledStatement, 1, hospitalId);
        
        // Loop through the results and add them to the feeds array
        while(sqlite3_step(compiledStatement) == SQLITE_ROW) 
        {
            int operatorId = sqlite3_column_int(compiledStatement, 0);
            NSString *firstname = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 1)];
            NSString *lastname = [NSString stringWithUTF8String:(const char*)sqlite3_column_text(compiledStatement, 2)];
            int hospitalId = sqlite3_column_int(compiledStatement, 3);
            
            LLOperator *op = [[LLOperator alloc] initWithOperatorId:operatorId firstname:firstname lastname:lastname hospitalId:hospitalId];
            
            // Add the animal object to the animals Array
            [cases setObject:op forKey:[NSNumber numberWithInt:operatorId]];
        }
    }
    else
    {
        NSLog(@"Database error when getOperatorsForHositalId: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return cases;
}

-(void)saveOperator:(LLOperator *)op
{
    sqlite3_stmt *stmt=nil;

    NSString *sql = @"INSERT OR REPLACE INTO Operator(operator_id, firstname, lastname, hospital_id) VALUES(?,?,?,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK) 
    {
        sqlite3_bind_int(stmt, 1, op.operatorId);
        sqlite3_bind_text(stmt, 2, [op.firstname UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_text(stmt, 3, [op.lastname UTF8String], -1, SQLITE_TRANSIENT);
        sqlite3_bind_int(stmt, 4, op.hospitalId);
        
        if (sqlite3_step(stmt) == SQLITE_DONE)
        {
        }
        else
        {
            NSLog(@"could not insert: %s\n", sqlite3_errmsg(database));
        }
    }
    else
    {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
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
        
        [buildToResource setObject:@"supportskipped" forKey:[NSNumber numberWithInt:44]];
        [buildToResource setObject:@"supportorder" forKey:[NSNumber numberWithInt:321]];
        [buildToResource setObject:@"forcepull" forKey:[NSNumber numberWithInt:336]];
        [buildToResource setObject:@"optionsubid" forKey:[NSNumber numberWithInt:411]];
        [buildToResource setObject:@"optionsubidkey" forKey:[NSNumber numberWithInt:423]];
        [buildToResource setObject:@"supportmultipleglobal" forKey:[NSNumber numberWithInt:433]];
        
        [self checkAndCreateDatabaseWithName:@"obstrep.db" updateResources:buildToResource];

    }
    return self;
}

- (void)dealloc {
    // Should never be called, but just here for clarity really.
}


@end
