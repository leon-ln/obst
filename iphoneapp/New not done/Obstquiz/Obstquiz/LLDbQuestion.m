//
//  LLDbQuestion.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-15.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLDbQuestion.h"

@implementation LLDbQuestion

@synthesize questionId = _questionId, quizId = _quizId, qtext = _qtext, explanation = _explanation, cindex = _cindex, html = _html;

-(id)initWithQuestionId:(int)questionId quizId:(int)quizId qtext:(NSString*)qtext explanation:(NSString*)explanation cindex:(int)cindex html:(BOOL)html
{
    if (self = [super init])
    {
        _quizId = quizId;
        _questionId = questionId;
        _qtext = qtext;
        _explanation = explanation;
        _cindex = cindex;
        _html = html;
    }
    
    return self;
}

@end
