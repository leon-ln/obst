//
//  LLQuizState.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-14.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLQuizState.h"
#import "LLUtil.h"

@implementation LLQuizState

@synthesize quizId = _quizId, userGuid = _userGuid, currentQuestionId = _currentQuestionId, started = _started, lastacive = _lastacive, finished = _finished, score = _score, numQuestions = _numQuestions, synced = _synced, stateGuid = _stateGuid;

-(BOOL)isFinished
{
    return self.finished > 0;
}

-(void)goToQuestionAtIndex:(int)index
{
    NSLog(@"Setting current question to: %i", index);
    _currentQuestionId = index;
    _synced = 0;
}

-(void)incScore
{
    _synced = 0;
    _lastacive = [LLUtil getCurrentTimeInMilliseconds];
    _score += 1;
}

-(void)setCompletedWithNumQuestions:(int)numQuestions
{
    _synced = 0;
    _lastacive = [LLUtil getCurrentTimeInMilliseconds];
    _finished = [LLUtil getCurrentTimeInMilliseconds];
    
    /* Upadting num questions in case something has happened to the quiz since it was started */
    _numQuestions = numQuestions;
}

-(id)initWithQuizId:(int)quizId userGuid:(NSString*)userGuid currentQuestionId:(int)currentQuestionId started:(int64_t)started lastactive:(int64_t)lastactive finished:(int64_t)finished score:(int)score numQuestions:(int)numQuestions synced:(int)synced stateGuid:(NSString *)stateGuid
{
    if (self = [super init])
    {
        _quizId = quizId;
        _userGuid = userGuid;
        _currentQuestionId = currentQuestionId;
        _started = started;
        _lastacive = lastactive;
        _finished = finished;
        _score = score;
        _numQuestions = numQuestions;
        _synced = synced;
        _stateGuid = stateGuid;
    }
    
    return self;
}

-(NSString*)description
{
    return [NSString stringWithFormat:@"quizId=%i, userGuid=%@, currentQuestionId=%i, started=%lli, lastactive=%lli, finished=%lli, score=%i, numQuestions=%i, stateGuid=%@", self.quizId,self.userGuid,self.currentQuestionId,self.started,self.lastacive,self.finished,self.score,self.numQuestions,self.stateGuid];
}

@end
