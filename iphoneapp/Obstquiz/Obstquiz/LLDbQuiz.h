//
//  LLDbQuiz.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-04-20.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface LLDbQuiz : NSObject

@property (assign,readonly) int quizId;
@property (assign,readonly) int cindex;

-(id)initWithQuizId:(int)quizId cindex:(int)cindex;

@end
