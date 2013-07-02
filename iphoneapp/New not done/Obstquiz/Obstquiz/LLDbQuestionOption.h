//
//  LLDbQuestionOption.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-15.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface LLDbQuestionOption : NSObject

@property (assign,readonly) int questionId;
@property (assign,readonly) int optionId;
@property (strong,readonly) NSString *otext;

-(id)initWithQuestionId:(int)questionId optionId:(int)optionId otext:(NSString*)otext;

@end
