//
//  LLDbSessionCase.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-19.
//
//

#import "LLDbSessionCase.h"

@implementation LLDbSessionCase

@synthesize sessionId = _sessionId, caseId = _caseId, caseType = _caseType, cindex = _cindex;

-(id)initWithId:(int)sessionId caseId:(int)caseId caseType:(int)caseType cindex:(int)cindex
{
    if (self = [super init])
    {
        _sessionId = sessionId;
        _caseId = caseId;
        _caseType = caseType;
        _cindex = cindex;
    }
    
    return self;
}

@end
