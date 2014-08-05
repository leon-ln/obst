//
//  LLCandidateCaseProcedure.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-21.
//
//

#import <Foundation/Foundation.h>

@interface LLCandidateCaseProcedure : NSObject

@property (strong) NSMutableArray *globalRating;
@property (strong,readonly) NSMutableArray *options;
@property (assign,readonly) int skipped;

-(void)setRowAnswerWithIndex:(int)index answer:(int)answer;
-(void)setRowSelectedWithIndex:(int)index;
-(void)setRowDeselectedWithIndex:(int)index;

-(int)getTotalGlobal;
-(int)getTotalOptions;

-(void)skipped:(int)skipped sessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId caseProcedureId:(int)caseProcedureId;

-(void)saveWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId caseProcedureId:(int)caseProcedureId;

-(id)initWithGlobalRating:(NSMutableArray*)globalRating options:(NSMutableArray*)options skipped:(int)skipped;

-(id)initWithOptionsSize:(int)optionsSize;

@end
