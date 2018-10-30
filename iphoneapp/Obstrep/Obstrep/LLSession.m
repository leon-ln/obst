//
//  LLSession.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-19.
//
//

#import "LLSession.h"
#import "LLSessionState.h"
#import "LLSqlHandler.h"
#import "LLUtil.h"
#import "LLCase.h"
#import "LLCommunicationHandler.h"


@implementation LLSession

@synthesize sessionId = _sessionId, cases = _cases, state = _state, candidateGuid = _candidateGuid, operatorId = _operatorId;

-(BOOL)isLastCaseForIndex:(NSInteger)index
{
    return ![self hasNextCaseForIndex:index];
}

-(BOOL)hasNextCaseForIndex:(NSInteger)index
{
    NSInteger cur = index;
    NSInteger num = [self numCases] - 1;
    
    return cur < num;
}

-(BOOL)isCompleted
{
    return [self.state isFinished];
}

-(id<LLCase>)startSession
{
    /* Is this a new session, if so create a new state for it */
    if(!self.state)
    {
        int64_t now = [LLUtil getCurrentTimeInMilliseconds];
        
        _state = [[LLSessionState alloc] initWithSessionId:self.sessionId operatorId:self.operatorId candidateGuid:self.candidateGuid started:now lastactive:now finished:0 synced:0];
        
        [[LLSqlHandler shared] saveSessionState:self.state];
        [[LLSqlHandler shared] updateCandidateLastActiveWithGuid:self.state.candidateGuid];
        
        [[LLCommunicationHandler shared] pushSync];
    }
    
    return [self nextCaseForIndex:-1];
}

-(id<LLCase>)nextCaseForIndex:(NSInteger)index
{
    NSInteger nextIndex = index + 1;
    
    assert(nextIndex < [self.cases count]);
    
    id<LLCase> next = [self.cases objectAtIndex:nextIndex];
    
    return next;
}

-(unsigned int)numCases
{
    return (unsigned int)[self.cases count];
}

-(void)saveStateWithCase:(id<LLCase>)cas
{
    if(self.state)
    {
        [cas saveWithSessionId:self.state.sessionId candidateGuid:self.state.candidateGuid opeartorId:self.state.operatorId];
        [[LLSqlHandler shared] saveSessionState:self.state];
        
        [[LLCommunicationHandler shared] pushSync];
    }
    else
    {
        NSLog(@"Tried to save session state with a null state");
    }
}

-(void)setCompletedWithSkipped:(NSArray*)skipped unskipped:(NSArray*)unskipped
{
    [self.state setCompleted];
    [[LLSqlHandler shared] saveSessionState:self.state];
    
    for (NSNumber *num in skipped)
    {
        id<LLCase> cas = [self.cases objectAtIndex:num.integerValue];
        
        [cas skipped:1 sessionId:self.state.sessionId candidateGuid:self.state.candidateGuid opeartorId:self.state.operatorId];
    }
    
    for (NSNumber *num in unskipped)
    {
        id<LLCase> cas = [self.cases objectAtIndex:num.integerValue];
        
        [cas skipped:0 sessionId:self.state.sessionId candidateGuid:self.state.candidateGuid opeartorId:self.state.operatorId];
    }
    
    [[LLCommunicationHandler shared] pushSync];
}

-(NSArray*)hasAnswers
{
    NSMutableArray *anss = [[NSMutableArray alloc] init];
    
    for (id<LLCase> cas in self.cases)
    {
        BOOL gotAnswer = [cas hasAnswerWithSessionId:self.sessionId candidateGuid:self.candidateGuid opeartorId:self.operatorId];
        
        if(gotAnswer)
        {
            [anss addObject:[NSNumber numberWithInteger:cas.index]];
        }
    }
    
    return anss;
}

-(NSString*)getTitleForCaseIndex:(NSInteger)index
{
    assert(index < [self.cases count]);
    
    id<LLCase> cas = [self.cases objectAtIndex:index];
    
    return cas.getCaseTitle;
}

-(id)initWithId:(unsigned int)sessionId operatorId:(int)operatorId candidateGuid:(NSString*)candidateGuid state:(LLSessionState*)state
{
    if (self = [super init])
    {
        _operatorId = operatorId;
        _sessionId = sessionId;
        _candidateGuid = candidateGuid;
        
        _cases = [[LLSqlHandler shared] getCasesForSessionId:self.sessionId];
        
        _state = state;
    }
    
    return self;
}

-(NSString*)description
{
    return [NSString stringWithFormat:@"sessionId=%i, operatorId=%i, candidateGuid=%@, cases=%@, state=%@", self.sessionId, self.operatorId, self.candidateGuid, self.cases, self.state];
}

@end
