//
//  LLSessionState.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-19.
//
//

#import "LLSessionState.h"
#import "LLUtil.h"
#import "LLSqlHandler.h"

@implementation LLSessionState

@synthesize sessionId = _sessionId, operatorId = _operatorId, candidateGuid = _candidateGuid, started = _started, lastacive = _lastacive, finished = _finished, synced = _synced;

-(BOOL)isFinished
{
    return self.finished > 0;
}

-(void)setCompleted
{
    _lastacive = [LLUtil getCurrentTimeInMilliseconds];
    _finished = self.lastacive;//[LLUtil getCurrentTimeInMilliseconds];
    _synced = 0;
}

-(NSString*)getName
{
    /*
    NSDate *added = [NSDate dateWithTimeIntervalSince1970:(self.started/1000)];
    
    NSDateFormatter *dateFormat = [[NSDateFormatter alloc] init];
    [dateFormat setDateFormat:@"yyyy-MM-dd HH:mm"];
    
    return [dateFormat stringFromDate:added];
     */
    int cindex = [[LLSqlHandler shared] getCindexForSessionId:self.sessionId];
    
    return [NSString stringWithFormat:@"Session %d", (cindex+1)];
}

-(id)initWithSessionId:(int)sessionId operatorId:(int)operatorId candidateGuid:(NSString*)candidateGuid started:(int64_t)started lastactive:(int64_t)lastactive finished:(int64_t)finished synced:(int)synced
{
    if (self = [super init])
    {
        _sessionId = sessionId;
        _operatorId = operatorId;
        _candidateGuid = candidateGuid;
        _started = started;
        _lastacive = lastactive;
        _finished = finished;
        _synced = synced;
    }
    
    return self;
}

-(NSString*)description
{
    return [NSString stringWithFormat:@"sessionId=%i, operatorId=%i, candidateGuid=%@, started=%lli, lastactive=%lli, finished=%lli, synced=%i", self.sessionId,self.operatorId,self.candidateGuid,self.started,self.lastacive,self.finished,self.synced];
}

@end
