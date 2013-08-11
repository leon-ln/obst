//
//  LLDbQuestionAnswer.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-15.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface LLDbQuestionAnswer : NSObject

@property (assign,readonly) int questionId;
@property (assign,readonly) int answerId;

-(id)initWithQuestionId:(int)questionId answerId:(int)answerId;

@end
