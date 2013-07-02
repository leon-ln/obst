//
//  LLCurrentUser.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-15.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface LLCurrentUser : NSObject

@property (assign) int operatorId;
@property (assign) int hospitalId;
@property (strong) NSString *session;
@property (assign) int persistent;

-(id)initWithOperatorId:(int)operatorId hospitalId:(int)hospitalId session:(NSString*)session persistent:(int)persistent;

@end
