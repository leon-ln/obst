//
//  LLDbCandidateCaseProcedureOption.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-21.
//
//

#import "LLDbCandidateCaseProcedureOption.h"

@implementation LLDbCandidateCaseProcedureOption

@synthesize sessionId = _sessionId, candidateGuid = _candidateGuid, operatorId = _operatorId, caseProcedureId = _caseProcedureId, optionId = _optionId, synced = _synced, answer = _answer;

-(id)initWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid operatorId:(int)operatorId caseProcedureId:(int)caseProcedureId optionId:(int)optionId answer:(int)answer synced:(int)synced
{
    if(self = [super init])
    {
        _sessionId = sessionId;
        _candidateGuid = candidateGuid;
        _operatorId = operatorId;
        _caseProcedureId = caseProcedureId;
        _synced = synced;
        _optionId = optionId;
        _answer = answer;
    }
    
    return self;
}


@end
