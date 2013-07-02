//
//  LLDbCandidateCaseProcedureGlobal.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-21.
//
//

#import <Foundation/Foundation.h>

@interface LLDbCandidateCaseProcedureGlobal : NSObject

@property (assign,readonly) int sessionId;
@property (strong,readonly) NSString *candidateGuid;
@property (assign,readonly) int operatorId;
@property (assign,readonly) int caseProcedureId;
@property (assign,readonly) int ratingIndex;
@property (assign,readonly) int answer;
@property (assign) int synced;


-(id)initWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid operatorId:(int)operatorId caseProcedureId:(int)caseProcedureId ratingIndex:(int)ratingIndex answer:(int)answer synced:(int)synced;

@end
