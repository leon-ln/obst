//
//  LLQuizHandler.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-13.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>

@class LLQuiz;

@interface LLQuizHandler : NSObject

@property (strong,readonly) LLQuiz *currentQuiz;

-(int)numQuizzes;
-(NSString*)quizNameForIndex:(unsigned int)index;

-(void)setCurrentQuizByIndex:(unsigned int)index;

-(BOOL)isCompletedForIndex:(unsigned int)index;

-(int)currentQuizId;

-(BOOL)updateQuizzes;

+ (id)shared;

@end
