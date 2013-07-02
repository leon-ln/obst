//
//  LLDbQuiz.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-04-20.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLDbQuiz.h"

@implementation LLDbQuiz

@synthesize quizId = _quizId, cindex = _cindex;

-(id)initWithQuizId:(int)quizId cindex:(int)cindex
{
    if (self = [super init])
    {
        _quizId = quizId;
        _cindex = cindex;
    }
    
    return self;
}

@end
