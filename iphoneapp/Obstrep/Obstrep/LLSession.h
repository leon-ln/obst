//
//  LLSession.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-19.
//
//

#import <Foundation/Foundation.h>

@protocol LLCase;
@class LLSessionState;

@interface LLSession : NSObject

@property (assign,readonly) unsigned int sessionId;
@property (assign,readonly) unsigned int operatorId;
@property (strong,readonly) NSArray *cases;
@property (strong,readonly) LLSessionState *state;
@property (strong,readonly) NSString *candidateGuid;


-(BOOL)isLastCaseForIndex:(NSInteger)index;
-(BOOL)hasNextCaseForIndex:(NSInteger)index;
-(BOOL)isCompleted;

-(id<LLCase>)startSession;
-(id<LLCase>)nextCaseForIndex:(NSInteger)index;

-(void)saveStateWithCase:(id<LLCase>)cas;

-(void)setCompletedWithSkipped:(NSArray*)skipped unskipped:(NSArray*)unskipped;

-(unsigned int)numCases;

-(NSArray*)hasAnswers;

-(NSString*)getTitleForCaseIndex:(NSInteger)index;

-(id)initWithId:(unsigned int)sessionId operatorId:(int)operatorId candidateGuid:(NSString*)candidateGuid state:(LLSessionState*)state;

@end
