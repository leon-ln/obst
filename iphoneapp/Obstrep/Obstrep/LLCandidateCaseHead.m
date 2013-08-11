//
//  LLCandidateCase.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-10.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import "LLCandidateCaseHead.h"
#import "LLCandidate.h"
#import "LLCaseHead.h"
#import "LLCommunicationHandler.h"
#import "LLUtil.h"

@implementation LLCandidateCaseHead

@synthesize sessionId = _sessionId, candidateGuid = _candidateGuid, operatorId = _operatorId, caseHeadId = _caseHeadId, ansPosition = _ansPosition, ansStation = _ansStation, synced = _synced, modified = _modified, skipped = _skipped;

- (id)initWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid operatorId:(int)operatorId caseHeadId:(int)caseHeadId ansStation:(int)ansStation ansPosition:(int)ansPosition  modified:(int64_t)modified synced:(int)synced skipped:(int)skipped
{
    
    if(self = [super init])
    {
        _sessionId = sessionId;
        _candidateGuid = candidateGuid;
        _operatorId = operatorId;
        _caseHeadId = caseHeadId;
        _ansStation = ansStation;
        _ansPosition = ansPosition;
        _synced = synced;
        _modified = modified;
        _skipped = skipped;
    }
    
    return self;
}

-(NSString*)description
{
    return [NSString stringWithFormat:@"sessionId=%i, operatorId=%i, candidateGuid=%@, caseHeadId=%i, ansStation=%i, ansPosition=%i, synced=%i, modified=%lli, skipped=%i", self.sessionId, self.operatorId, self.candidateGuid, self.caseHeadId, self.ansStation, self.ansPosition, self.synced, self.modified, self.skipped];
}


@end
