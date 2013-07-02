//
//  LLQuizState.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-14.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved. 
// 

#import <Foundation/Foundation.h>

@interface LLQuizState : NSObject

@property (strong,readonly) NSString *stateGuid;
@property (assign,readonly) int quizId;
@property (strong,readonly) NSString* userGuid;
@property (assign,readonly) int currentQuestionId;
@property (assign,readonly) int64_t started;
@property (assign,readonly) int64_t lastacive;
@property (assign,readonly) int64_t finished;
@property (assign,readonly) int score;
@property (assign,readonly) int numQuestions;
@property (assign) int synced;

-(BOOL)isFinished;

-(void)incScore;

-(void)goToQuestionAtIndex:(int)index;

-(void)setCompletedWithNumQuestions:(int)numQuestions;

-(id)initWithQuizId:(int)quizId userGuid:(NSString*)userGuid currentQuestionId:(int)currentQuestionId started:(int64_t)started lastactive:(int64_t)lastactive finished:(int64_t)finished score:(int)score numQuestions:(int)numQuestions synced:(int)synced stateGuid:(NSString*)stateGuid;

@end
