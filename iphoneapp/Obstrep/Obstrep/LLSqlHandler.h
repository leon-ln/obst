//
//  LLSqlHandler.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-12.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "LLSqlHandlerLib.h"

@class LLCaseHead;
@class LLCandidate;
@class LLCandidateCaseHead;
@class LLCurrentUser;
@class LLOperator;
@class LLSessionState;
@class LLCandidateCaseProcedure;
@class LLDbCandidateCaseProcedure;
@class LLDbCandidateCaseProcedureGlobal;
@class LLDbCandidateCaseProcedureOption;
@class LLDbSession;

@interface LLSqlHandler : LLSqlHandlerLib

-(NSArray*)getCasesForSessionId:(unsigned int)sessionId;
//-(void)fixSessionTable;
//-(int)getRandomSessionIdForCandidate:(NSString*)candidateGuid;
-(int)getNextSessionIdForCandidate:(NSString*)candidateGuid;

-(void)saveCaseHeads:(NSMutableArray*)cases;

-(void)saveCaseProcedures:(NSMutableArray*)cases;
-(void)saveCaseProcedureOptions:(NSMutableArray*)opts;
-(void)saveSessionCases:(NSMutableArray*)cases;

-(NSArray*)getSessionStatesForOperatorId:(int)operatorId candidateGuid:(NSString*)candidateGuid onlyOpen:(BOOL)onlyOpen;

-(void)saveSessionState:(LLSessionState*)state;
-(NSArray*)getSessionStateUnsynced;

-(LLCurrentUser*)getCurrentUser;

-(void)saveCurrentUser:(LLCurrentUser*)currentUser;

-(void)saveSessions:(NSMutableArray *)sessions;
-(void)saveSession:(LLDbSession *)session;

-(void)saveCandidates:(NSMutableArray *)candidates;
-(void)saveCandidate:(LLCandidate*)candidate;
-(void)updateCandidateLastActiveWithGuid:(NSString*)guid;

-(NSMutableArray*)getCandidatesWithOnlyUnSynced:(BOOL)onlyUnSynced hospitalId:(int)hospitalId;

-(LLCandidateCaseProcedure*)getCandidateCaseProcedureWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId caseProcedureId:(int)caseProcedureId;
-(void)saveCandidateCaseProcedureOption:(LLDbCandidateCaseProcedureOption *)candCase;
-(void)saveCandidateCaseProcedureGlobal:(LLDbCandidateCaseProcedureGlobal *)candCase;
-(void)saveCandidateCaseProcedure:(LLDbCandidateCaseProcedure *)candCase;

-(NSArray*)getCandidateCaseProcedureUnsynced;
-(NSMutableArray*)getGlobalRatingUnsynced;
-(NSMutableArray*)getOptionsUnsynced;

-(LLCandidateCaseHead*)getCandidateCaseHeadWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId caseHeadId:(int)caseHeadId;
-(NSMutableArray*)getCandidateCaseHeadsWithOnlyUnSynced:(BOOL)onlyUnSynced;

-(void)saveCandidateCaseHead:(LLCandidateCaseHead*)candCase;

-(NSMutableDictionary*)getOperatorsForHospitalId:(int)hospitalId;
-(void)saveOperator:(LLOperator *)op;

+ (id)shared;

@end
