//
//  LLQuestionAnswer.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-12.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.   
//

#import <UIKit/UIKit.h>
#import "LLQuestionAnswer.h"
#import "LLQuestion.h"

@implementation LLQuestionAnswer

@synthesize options = _options, answers = _answers, userAnswers = _userAnswers, questionId = _questionId, explanation = _explanation, index = _index;

-(NSString*)getTextForAnswerRowIndex:(unsigned int)index
{
    return [self.options objectAtIndex:[[self.answers objectAtIndex: index] integerValue]];
}

-(NSString*)getOptionForAnswerRowIndex:(unsigned int)index
{
    return [LLQuestion getOptionForIndex: [[self.answers objectAtIndex: index] integerValue]];
}

-(NSString*)getTextForUserAnswerRowIndex:(unsigned int)index
{
    return [self.options objectAtIndex:[[self.userAnswers objectAtIndex: index] integerValue]];
}

-(NSString*)getOptionForUserAnswerRowIndex:(unsigned int)index
{
    return [LLQuestion getOptionForIndex: [[self.userAnswers objectAtIndex: index] integerValue]];
}

-(BOOL)isCorrectForUserAnswerRowIndex:(unsigned int)index
{
    unsigned int answer = [[self.userAnswers objectAtIndex: index] integerValue];
    
    return [self isCorrectWithIndex:answer];
}

-(int)getAnswerRows
{
    return [self.answers count];
}

-(int)getUserAnswerRows
{
    return [self.userAnswers count];
}

-(BOOL)isCorrectWithIndex:(unsigned int)index
{
    return [self.answers containsObject:[NSNumber numberWithInt:index]];
}

-(BOOL)isCorrect
{
    if([self.userAnswers count] == [self.answers count])
    {
        for (NSNumber *ans in self.userAnswers)
        {
            if(![self.answers containsObject:ans])
            {
                return NO;
            }
        }
        
        return YES;
    }
    
    return NO;
}

-(id)initWithQuestionId:(unsigned int)questionId options:(NSArray*)options answers:(NSArray*)answers userAnswers:(NSArray*)userAnswers explanation:(NSString*)explanation index:(int)index
{
    if (self = [super init])
    {
        _questionId = questionId;
        _options = options;
        _answers = answers;
        _userAnswers = userAnswers;
        _explanation = explanation;
        _index = index;
    }
    
    return self;
}

-(NSString*)description
{
    return [NSString stringWithFormat:@"questionId=%i, options=%@, answers=%@, userAnswers=%@, explanation=%@", self.questionId,self.options,self.answers,self.userAnswers,self.explanation];
}

@end
