//
//  LLQuizAvailable.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-15.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface LLQuizAvailable : NSObject

@property (assign,readonly) int quizId;
@property (strong,readonly) NSString* userGuid;
@property (assign,readonly) int64_t dateavailable;
@property (assign) int synced;

-(id) initWithQuizId:(int)quizId userGuid:(NSString*)userGuid dateavailable:(int64_t)dateavailable synced:(int)synced;

-(NSString*)description;

@end
