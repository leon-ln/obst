//
//  LLDbCandidateCaseProcedure.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-21.
//
//

#import "LLDbCandidateCaseProcedure.h"

@implementation LLDbCandidateCaseProcedure

@synthesize sessionId = _sessionId, candidateGuid = _candidateGuid, operatorId = _operatorId, caseProcedureId = _caseProcedureId, modified = _modified, synced = _synced, skipped = _skipped;

-(id)initWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid operatorId:(int)operatorId caseProcedureId:(int)caseProcedureId modified:(int64_t)modified synced:(int)synced skipped:(int)skipped
{
    if(self = [super init])
    {
        _sessionId = sessionId;
        _candidateGuid = candidateGuid;
        _operatorId = operatorId;
        _caseProcedureId = caseProcedureId;
        _synced = synced;
        _modified = modified;
        _skipped = skipped;
    }
    
    return self;
}

@end