//
//  LLQuestion.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-12.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLQuestion.h"
#import "LLQuestionAnswer.h"
#import "LLQuizHandler.h"
#import "LLQuiz.h"
#import "LLSqlHandler.h"
#import "LLQuizState.h"
#import "LLCommunicationHandler.h"

@implementation LLQuestion


@synthesize questionId = _questionId, text = _text, options = _options, answers = _answers, explanation = _explanation, canEdit = _canEdit, index = _index, html = _html;

-(NSString*)getTextForRowIndex:(unsigned int)index
{
    if(index == 0)
    {
        return self.text;
    }
    else
    {
        assert((index-1) < [self.options count]);
        
        return self.options[index-1];
    }
    
}

-(NSString*)getOptionForRowIndex:(unsigned int)index
{
    return [LLQuestion getOptionForIndex:index-1];
}

+(NSString*)getOptionForIndex:(int)index
{
    static NSString  *OPTION_LETER[] = {@"A",@"B",@"C",@"D",@"E",@"F",@"G",@"H",@"I",@"J",@"K",@"L",@"M",@"N",@"O",@"P",@"Q",@"R",@"S",@"T",@"U",@"V",@"W",@"X",@"Y",@"Z"};

    //return [NSString stringWithFormat:@"%c", index + 'A'];
    if(index < 0)
    {
        return @"";
    }
    else
    {
        return [NSString stringWithFormat:@"%@%@", OPTION_LETER[index%26], [self getOptionForIndex:index-26]];
    }
    
}

-(int)getQuestionRows
{
    return [self.options count] + 1;
}

-(LLQuestionAnswer*)getAnswer:(NSArray*)userAnswers quizId:(int)quizId
{
    // Adjust the answers to thier corect index
    NSMutableArray *userAnswersCorrected = [[NSMutableArray alloc] init];
    
    for (NSNumber *i in userAnswers)
    {
        [userAnswersCorrected addObject:[NSNumber numberWithInt:i.integerValue-1]];
    }
   
    LLQuestionAnswer *ans = [[LLQuestionAnswer alloc] initWithQuestionId:self.questionId options:self.options answers:self.answers userAnswers:[NSArray arrayWithArray:userAnswersCorrected] explanation:self.explanation index:self.index];
    
    if(self.canEdit)
    {
        if([ans isCorrect])
        {
            [[[LLQuizHandler shared] currentQuiz] incScore];
        }
        
        NSString *stateGuid = [[[[LLQuizHandler shared] currentQuiz] state] stateGuid];
        
        NSLog(@"Question stateGuid: %@", stateGuid);
        
        // Save data to database
        [[LLSqlHandler shared] saveUserAnswers:userAnswersCorrected correct:[ans isCorrect] quizId:quizId questionId:self.questionId stateGuid:stateGuid];
        
        if([[[LLQuizHandler shared] currentQuiz] isLastQuestionForIndex:self.index])
        {
            [[[LLQuizHandler shared] currentQuiz] setCompleted];
        }
        
        [[[LLQuizHandler shared] currentQuiz] saveState];
        
        [[LLCommunicationHandler shared] pushSync];
    }
    
    // The answer has been given, it's no longer possible to edit this question.
    _canEdit = NO;
    
    return ans;
}

-(id)initWithId:(unsigned int)questionId text:(NSString*)text options:(NSArray*)options answers:(NSArray*)answers explanation:(NSString*)explanation index:(int)index html:(BOOL)html
{
    if (self = [super init])
    {
        _questionId = questionId;
        _text = text;
        _options = options;
        _answers = answers;
        _explanation = explanation;
        _canEdit = YES;
        _index = index;
        _html = html;
    }
    
    return self;
}

-(NSString*)description
{
    return [NSString stringWithFormat:@"questionId=%i, options=%@, answers=%@, explanation=%@", self.questionId,self.options,self.answers,self.explanation];
}

@end
