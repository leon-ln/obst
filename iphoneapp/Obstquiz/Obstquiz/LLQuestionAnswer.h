//
//  LLQuestionAnswer.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-12.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface LLQuestionAnswer : NSObject

@property (assign,readonly) unsigned int questionId;
@property (strong,readonly) NSArray *options;
@property (strong,readonly) NSArray *answers;
@property (strong,readonly) NSArray *userAnswers;
@property (strong,readonly) NSString *explanation;
@property (assign,readonly) int index;


-(NSString*)getTextForAnswerRowIndex:(unsigned int)index;
-(NSString*)getOptionForAnswerRowIndex:(unsigned int)index;

-(NSString*)getTextForUserAnswerRowIndex:(unsigned int)index;
-(NSString*)getOptionForUserAnswerRowIndex:(unsigned int)index;
-(BOOL)isCorrectForUserAnswerRowIndex:(unsigned int)index;
-(BOOL)isCorrect;


-(int)getAnswerRows;
-(int)getUserAnswerRows;

-(id)initWithQuestionId:(unsigned int)questionId options:(NSArray*)options answers:(NSArray*)answers userAnswers:(NSArray*)userAnswers explanation:(NSString*)explanation index:(int)index;

-(NSString*)description;

@end
