//
//  LLQuiz.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-13.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLQuestion.h"
#import "LLQuiz.h"
#import "LLSqlHandler.h"
#import "LLQuizState.h"
#import "LLUtil.h"
#import "LLNoteHandler.h"
#import "LLCommunicationHandler.h"

@interface LLQuiz()
{
    //unsigned int nextQuestion;
    //int startedAtQuestion;
}
@end

@implementation LLQuiz

@synthesize quizId = _quizId, questions = _questions, state = _state;

-(BOOL)isLastQuestionForIndex:(int)index
{
    return ![self hasNextQuestionForIndex:index];
}

-(BOOL)hasNextQuestionForIndex:(int)index
{
    int cur = index;
    int num = [self numQuestions] - 1;
 
    return cur < num;
}

-(BOOL)isCompleted
{
    return [self.state isFinished];
}

-(LLQuestion*)startQuiz
{
    NSString *userGuid = [self.state userGuid];
    _state = [[LLSqlHandler shared] getLatestQuizStateForQuizId:self.quizId userGuid:userGuid];
    
    /* If the quiz was previously finished, or not started, start a new one */
    if(!self.state || [self.state finished] > 0 || [self.state started] == 0)
    {
        int64_t now = [LLUtil getCurrentTimeInMilliseconds];
        int numQuestions = [self numQuestions];
        
        NSString *guid = [LLUtil getUUID];
        
        _state = [[LLQuizState alloc] initWithQuizId:self.quizId userGuid:userGuid currentQuestionId:-1 started:now lastactive:now finished:0 score:0 numQuestions:numQuestions synced:0 stateGuid:guid];
        
        for (LLQuestion *q in self.questions)
        {
            [q setCanEdit:YES];
        }
        
        [self saveState];
        
        [[LLCommunicationHandler shared] pushSync];
    }

    return [self nextQuestionForIndex:self.state.currentQuestionId];
}

-(LLQuestion*)nextQuestionForIndex:(int)index
{
    int newIndex = index+1;
    
    [self.state goToQuestionAtIndex:newIndex];
    
    assert(newIndex < [self.questions count]);
    
    NSLog(@"Getting question: %i", index);
    LLQuestion *next = [self.questions objectAtIndex:newIndex];
    
    NSLog(@"Next question: %@", next);
    
    return next;
}

-(unsigned int)currentQuestionIndex
{
    return [self.state currentQuestionId] + 1;
}

-(unsigned int)numQuestions
{
    return [self.questions count];
}

-(void)incScore
{
    [self.state incScore];
}

-(int)score
{
    return [self.state score];
}

-(void)saveState
{
    [[LLSqlHandler shared] saveQuizState:self.state];
}

-(void)setCompleted
{
    [self.state setCompletedWithNumQuestions:[self numQuestions]];
    
    [LLNoteHandler cancelReminder];
}

-(id)initWithId:(unsigned int)quizId userGuid:(NSString*)userGuid
{
    if (self = [super init])
    {
        _quizId = quizId;

        _questions = [[LLSqlHandler shared] loadQuestionsForQuizId:self.quizId];
        
        _state = [[LLSqlHandler shared] getLatestQuizStateForQuizId:self.quizId userGuid:userGuid];
        
        /* If we haven't started yet, just allocate a object for showing the 0 score, but we don't start till theuser choose a quiz */
        if(!self.state)
        {
            int numQuestions = [self numQuestions];
            
            NSString *guid = [LLUtil getUUID];
            
            _state = [[LLQuizState alloc] initWithQuizId:self.quizId userGuid:userGuid currentQuestionId:-1 started:0 lastactive:0 finished:0 score:0 numQuestions:numQuestions synced:0 stateGuid:guid];
        }
    }
    
    return self;
}

-(NSString*)description
{
    return [NSString stringWithFormat:@"quizId=%i, questions=%@, state=%@", self.quizId,self.questions,self.state];
}

@end
