//
//  LLCaseProcedureOption.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-23.
//
//

#import "LLDbCaseProcedureOption.h"

@implementation LLDbCaseProcedureOption

@synthesize caseProcedureId = _caseProcedureId, otext = _otext, optionId = _optionId;

-(id)initWithCaseProcedureId:(int)caseProcedureId optionId:(int)optionId otext:(NSString *)otext
{
    if(self = [super init])
    {
        _caseProcedureId = caseProcedureId;
        _otext = otext;
        _optionId = optionId;
    }
    
    return self;
}

@end