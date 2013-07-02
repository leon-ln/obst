//
//  LLDbQuestionOption.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-15.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLDbQuestionOption.h"

@implementation LLDbQuestionOption

@synthesize questionId = _questionId, optionId = _optionId, otext = _otext;

-(id)initWithQuestionId:(int)questionId optionId:(int)optionId otext:(NSString*)otext
{
    if (self = [super init])
    {
        _optionId = optionId;
        _questionId = questionId;
        _otext = otext;
    }
    
    return self;
}

@end
