//
//  LLDbQuestion.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-15.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface LLDbQuestion : NSObject

@property (assign,readonly) int questionId;
@property (assign,readonly) int quizId;
@property (strong,readonly) NSString *qtext;
@property (strong,readonly) NSString *explanation;
@property (assign,readonly) int cindex;
@property (assign,readonly) BOOL html;

-(id)initWithQuestionId:(int)questionId quizId:(int)quizId qtext:(NSString*)qtext explanation:(NSString*)explanation cindex:(int)cindex html:(BOOL)html;

@end
