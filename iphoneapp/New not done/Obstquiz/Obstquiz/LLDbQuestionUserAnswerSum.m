//
//  LLDbQuestionUserAnswerSum.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-15.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLDbQuestionUserAnswerSum.h"

@implementation LLDbQuestionUserAnswerSum

@synthesize quizId = _quizId, questionId = _questionId, userGuid = _userGuid, correct = _correct, stamp = _stamp, synced = _synced, stateGuid = _stateGuid;

-(id)initWithQuizId:(int)quizId questionId:(int)questionId userGuid:(NSString*)userGuid correct:(int)correct stamp:(int64_t)stamp synced:(int)synced stateGuid:(NSString*)stateGuid
{
    if (self = [super init])
    {
        _quizId = quizId;
        _questionId = questionId;
        _userGuid = userGuid;
        _correct = correct;
        _stamp = stamp;
        _synced = synced;
        _stateGuid = stateGuid;
    }
    
    return self;
}

@end
