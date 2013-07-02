//
//  LLDbCaseProcedure.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-23.
//
//

#import "LLDbCaseProcedure.h"

@implementation LLDbCaseProcedure

@synthesize caseProcedureId = _caseProcedureId, description = _description;

-(id)initWithCaseProcedureId:(int)caseProcedureId description:(NSString *)description
{
    if(self = [super init])
    {
        _caseProcedureId = caseProcedureId;
        _description = description;
    }
    
    return self;
}

@end
