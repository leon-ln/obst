//
//  LLQuiz.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-13.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>

@class LLQuestion;
@class LLQuizState;

@interface LLQuiz : NSObject

@property (assign,readonly) unsigned int quizId;
@property (strong,readonly) NSArray *questions;
@property (strong,readonly) LLQuizState *state;

-(BOOL)isLastQuestionForIndex:(int)index;
-(BOOL)hasNextQuestionForIndex:(int)index;
-(BOOL)isCompleted;

-(LLQuestion*)startQuiz;
-(LLQuestion*)nextQuestionForIndex:(int)index;

-(unsigned int)currentQuestionIndex;

-(void)incScore;

-(int)score;

-(void)saveState;

-(void)setCompleted;

-(unsigned int)numQuestions;

-(id)initWithId:(unsigned int)quizId userGuid:(NSString*)userGuid;

-(NSString*)description;
@end
