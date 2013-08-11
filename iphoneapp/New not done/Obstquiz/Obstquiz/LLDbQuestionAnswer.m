//
//  LLDbQuestionAnswer.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-15.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLDbQuestionAnswer.h"

@implementation LLDbQuestionAnswer

@synthesize questionId = _questionId, answerId = _answerId;

-(id)initWithQuestionId:(int)questionId answerId:(int)answerId
{
    if (self = [super init])
    {
        _answerId = answerId;
        _questionId = questionId;
    }
    
    return self;
}

@end
