//
//  LLSessionHandler.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-19.
//
//

#import <Foundation/Foundation.h>
#import "LLCase.h"

@class LLSession;
@class LLSessionState;

@interface LLSessionHandler : NSObject

@property (nonatomic, strong) LLSession *currentSession;

-(NSArray*)getSessionsForCandidateGuid:(NSString*)candidateGuid onlyOpen:(BOOL)onlyOpen;

-(id<LLCase>)startSessionWithSessionState:(LLSessionState*)state;
-(id<LLCase>)startSessionNewForCandidateGuid:(NSString*)candidateGuid;


+ (id)shared;

@end
