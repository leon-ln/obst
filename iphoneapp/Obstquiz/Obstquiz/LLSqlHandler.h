//
//  LLSqlHandler.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-11.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "LLSqlHandlerLib.h"

@class LLCurrentUser;
@class LLQuizState;
@class LLQuizAvailable;
@class LLDbQuiz;

@interface LLSqlHandler : LLSqlHandlerLib

//-(void)fixQuizTable;
-(void)saveStartdate:(int64_t)startdate;
-(int64_t)getStartdate;

-(void)saveQuizs:(NSArray*)quizs;
-(void)saveQuiz:(LLDbQuiz*)q;

-(void)saveQuestionOptions:(NSArray*)qas;
-(void)saveQuestionAnswers:(NSArray*)qas;
-(void)saveQuestions:(NSArray*)questions;
-(int)getMaxQuestionId;

//-(int)getRandomQuizId:(NSString*)userGuid;
-(int)getNextQuizId:(NSString*)userGuid;

-(void)saveQuizAvailable:(LLQuizAvailable*)quiz;
-(NSMutableArray*)getAvailableQuizzesForUserGuid:(NSString*)userGuid;
-(NSMutableArray*)getUnsyncedAvailableQuizzes;

-(void)saveQuizState:(LLQuizState*)state;
-(LLQuizState*)getLatestQuizStateForQuizId:(int)quizId userGuid:(NSString*)userGuid;
-(NSArray*)getUnsyncedQuizState;

-(LLCurrentUser*)getCurrentUser;
-(void)saveCurrentUser:(LLCurrentUser*)currentUser;

-(NSArray*)getUnsyncedQuestionUserAnswerWithSum:(BOOL)sum;
-(void)saveUserAnswerSums:(NSArray*)uass;
-(void)saveUserAnswers:(NSArray*)uass;

-(void)saveUserAnswers:(NSArray*)userAnswers correct:(BOOL)correct quizId:(int)quizId questionId:(int)questionId stateGuid:(NSString*)stateGuid;

-(NSArray*)loadQuestionsForQuizId:(unsigned int)quizId;

+ (id)shared;

@end
