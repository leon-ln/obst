//
//  LLDbSession.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-04-20.
//
//

#import "LLDbSession.h"

@implementation LLDbSession

@synthesize sessionId = _sessionId, cindex = _cindex;

-(id)initWithId:(int)sessionId cindex:(int)cindex
{
    if (self = [super init])
    {
        _sessionId = sessionId;
        _cindex = cindex;
    }
    
    return self;
}

@end
