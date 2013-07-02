//
//  LLSessionHandler.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-19.
//
//

#import "LLSessionHandler.h"
#import "LLSqlHandler.h"
#import "LLCommunicationHandler.h"
#import "LLSession.h"
#import "LLSessionState.h"

@implementation LLSessionHandler

@synthesize currentSession = _currentSession;

-(NSArray*)getSessionsForCandidateGuid:(NSString*)candidateGuid onlyOpen:(BOOL)onlyOpen
{
    int opeartorId = [[LLCommunicationHandler shared] getCurrentOperatorId];
    
    return [[LLSqlHandler shared] getSessionStatesForOperatorId:opeartorId candidateGuid:candidateGuid onlyOpen:onlyOpen];
}

-(id<LLCase>)startSessionWithSessionState:(LLSessionState*)state
{
    _currentSession = [[LLSession alloc] initWithId:state.sessionId operatorId:state.operatorId candidateGuid:state.candidateGuid state:state];
    
    return [self.currentSession startSession];
}

-(id<LLCase>)startSessionNewForCandidateGuid:(NSString*)candidateGuid
{
    int opeartorId = [[LLCommunicationHandler shared] getCurrentOperatorId];
    
    int sessionId = [[LLSqlHandler shared] getNextSessionIdForCandidate:candidateGuid];
    
    if(sessionId > 0)
    {
        _currentSession = [[LLSession alloc] initWithId:sessionId operatorId:opeartorId candidateGuid:candidateGuid state:nil];
        
        return [self.currentSession startSession];
    }
    else
    {
        NSLog(@"Got no new session id from LLSqlHandler.getRandomSessionIdForCandidate()");
        
        return nil;
    }
}

#pragma mark Singleton Methods

+ (id)shared {
    static LLSessionHandler *sharedCH = nil;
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
        _currentSession = nil;
    }
    return self;
}

- (void)dealloc {
    // Should never be called, but just here for clarity really.
}

@end
