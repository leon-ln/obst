//
//  LLCandidate.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-08.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface LLCandidate : NSObject

@property (strong) NSString *firstname;
@property (strong) NSString *lastname;
@property (strong) NSString *guid;
@property (assign) int hospitalId;
@property (assign) int64_t lastActive;
@property (assign) int synced;

-   (id)initWithFirstname:(NSString*)firstname lastname:(NSString*)lastname guid:(NSString*)guid hospitalId:(int)hospitalId synced:(int)synced lastActive:(int64_t)lastActive;

- (NSComparisonResult)compareAlpha:(LLCandidate*)other;
- (NSComparisonResult)comparePrio:(LLCandidate*)other;

@end
