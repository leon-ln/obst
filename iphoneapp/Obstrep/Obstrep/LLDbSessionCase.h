//
//  LLDbSessionCase.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-19.
//
//

#import <Foundation/Foundation.h>

@interface LLDbSessionCase : NSObject

@property (assign,readonly) int sessionId;
@property (assign,readonly) int caseId;
@property (assign,readonly) int caseType;
@property (assign,readonly) int cindex;

-(id)initWithId:(int)sessionId caseId:(int)caseId caseType:(int)caseType cindex:(int)cindex;

@end
