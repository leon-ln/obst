//
//  LLCandidateCase.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-10.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import <UIKit/UIKit.h>

@class LLCandidate;
@class LLCaseHead;

@interface LLCandidateCaseHead : NSObject

@property (assign,readonly) int sessionId;
@property (strong,readonly) NSString *candidateGuid;
@property (assign,readonly) int operatorId;
@property (assign,readonly) int caseHeadId;
@property (assign,readonly) int ansStation;
@property (assign,readonly) int ansPosition;
@property (assign,readonly) int64_t modified;
@property (assign) int synced;
@property (assign,readonly) int skipped;


- (id)initWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid operatorId:(int)operatorId caseHeadId:(int)caseHeadId ansStation:(int)ansStation ansPosition:(int)ansPosition  modified:(int64_t)modified synced:(int)synced skipped:(int)skipped;
-(NSString*)description;

@end