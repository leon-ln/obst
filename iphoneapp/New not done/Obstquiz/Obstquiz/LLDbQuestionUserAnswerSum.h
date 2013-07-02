//
//  LLDbQuestionUserAnswerSum.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-15.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface LLDbQuestionUserAnswerSum : NSObject

@property (assign,readonly) int quizId;
@property (assign,readonly) int questionId;
@property (strong,readonly) NSString *userGuid;
@property (assign,readonly) int correct;
@property (assign,readonly) int64_t stamp;
@property (assign) int synced;
@property (strong,readonly) NSString* stateGuid;

-(id)initWithQuizId:(int)quizId questionId:(int)questionId userGuid:(NSString*)userGuid correct:(int)correct stamp:(int64_t)stamp synced:(int)synced stateGuid:(NSString*)stateGuid;

@end
