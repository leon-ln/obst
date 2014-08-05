//
//  LLCaseProcedureOption.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-23.
//
//

#import "LLDbCaseProcedureOption.h"

@implementation LLDbCaseProcedureOption

@synthesize caseProcedureId = _caseProcedureId, otext = _otext, optionId = _optionId, subId = _subId;

- (NSComparisonResult)compare:(LLDbCaseProcedureOption *)otherObject
{
    if (self.subId > otherObject.subId) {
        return (NSComparisonResult)NSOrderedDescending;
    }
    
    if (self.subId < otherObject.subId) {
        return (NSComparisonResult)NSOrderedAscending;
    }
    
    return (NSComparisonResult)NSOrderedSame;
}

-(id)initWithCaseProcedureId:(int)caseProcedureId optionId:(int)optionId subId:(int)subId otext:(NSString *)otext
{
    if(self = [super init])
    {
        _caseProcedureId = caseProcedureId;
        _otext = otext;
        _optionId = optionId;
        _subId = subId;
    }
    
    return self;
}

@end