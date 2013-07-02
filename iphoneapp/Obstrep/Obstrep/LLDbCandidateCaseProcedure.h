//
//  LLDbCandidateCaseProcedure.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-21.
//
//

#import <Foundation/Foundation.h>

@interface LLDbCandidateCaseProcedure : NSObject

@property (assign,readonly) int sessionId;
@property (strong,readonly) NSString *candidateGuid;
@property (assign,readonly) int operatorId;
@property (assign,readonly) int caseProcedureId;
@property (assign,readonly) int64_t modified;
@property (assign) int synced;
@property (assign,readonly) int skipped;

-(id)initWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid operatorId:(int)operatorId caseProcedureId:(int)caseProcedureId modified:(int64_t)modified synced:(int)synced skipped:(int)skipped;

@end
