//
//  LLDbSession.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-04-20.
//
//

#import <Foundation/Foundation.h>

@interface LLDbSession : NSObject

@property (assign,readonly) int sessionId;
@property (assign,readonly) int cindex;

-(id)initWithId:(int)sessionId cindex:(int)cindex;

@end
