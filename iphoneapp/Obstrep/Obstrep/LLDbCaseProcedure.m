//
//  LLDbCaseProcedure.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-23.
//
//

#import "LLDbCaseProcedure.h"

@implementation LLDbCaseProcedure

@synthesize caseProcedureId = _caseProcedureId, description = _description, globalRatingId = _globalRatingId;

-(id)initWithCaseProcedureId:(int)caseProcedureId description:(NSString *)description globalRatingId:(int)globalRatingId
{
    if(self = [super init])
    {
        _caseProcedureId = caseProcedureId;
        _description = description;
        _globalRatingId = globalRatingId;
    }
    
    return self;
}

@end
