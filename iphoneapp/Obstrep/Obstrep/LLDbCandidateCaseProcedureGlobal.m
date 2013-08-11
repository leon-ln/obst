//
//  LLDbCandidateCaseProcedureGlobal.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-21.
//
//

#import "LLDbCandidateCaseProcedureGlobal.h"

@implementation LLDbCandidateCaseProcedureGlobal

@synthesize sessionId = _sessionId, candidateGuid = _candidateGuid, operatorId = _operatorId, caseProcedureId = _caseProcedureId, ratingIndex = _ratingIndex, synced = _synced, answer = _answer;

-(id)initWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid operatorId:(int)operatorId caseProcedureId:(int)caseProcedureId ratingIndex:(int)ratingIndex answer:(int)answer synced:(int)synced
{
    if(self = [super init])
    {
        _sessionId = sessionId;
        _candidateGuid = candidateGuid;
        _operatorId = operatorId;
        _caseProcedureId = caseProcedureId;
        _synced = synced;
        _ratingIndex = ratingIndex;
        _answer = answer;
    }
    
    return self;
}

@end
