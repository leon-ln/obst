//
//  LLSessionState.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-19.
//
//

#import <Foundation/Foundation.h>

@interface LLSessionState : NSObject

@property (assign,readonly) int sessionId;
@property (strong,readonly) NSString* candidateGuid;
@property (assign,readonly) int operatorId;
@property (assign,readonly) int64_t started;
@property (assign,readonly) int64_t lastacive;
@property (assign,readonly) int64_t finished;
@property (assign) int synced;

-(BOOL)isFinished;

-(void)setCompleted;

-(NSString*)getName;

-(id)initWithSessionId:(int)sessionId operatorId:(int)operatorId candidateGuid:(NSString*)candidateGuid started:(int64_t)started lastactive:(int64_t)lastactive finished:(int64_t)finished synced:(int)synced;

-(NSString*)description;

@end
