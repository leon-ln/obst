//
//  LLQuestion.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-12.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>

@class LLQuestionAnswer;

@interface LLQuestion : NSObject

@property (assign,readonly) unsigned int questionId;
@property (assign) BOOL canEdit;
@property (strong,readonly) NSString *text;
@property (strong,readonly) NSArray *options;
@property (strong,readonly) NSArray *answers;
@property (strong,readonly) NSString *explanation;
@property (assign,readonly) int index;
@property (assign,readonly) BOOL html;


-(NSString*)getTextForRowIndex:(unsigned int)index;

-(NSString*)getOptionForRowIndex:(unsigned int)index;

-(int)getQuestionRows;

-(LLQuestionAnswer*)getAnswer:(NSArray*)userAnswers quizId:(int)quizId;

+(NSString*)getOptionForIndex:(int)index;

-(id)initWithId:(unsigned int)questionId text:(NSString*)text options:(NSArray*)options answers:(NSArray*)answers explanation:(NSString*)explanation index:(int)index html:(BOOL)html;

-(NSString*)description;

@end
