//
//  LLCurrentUser.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-14.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface LLCurrentUser : NSObject

@property (strong,readonly) NSString *userGuid;
@property (strong,readonly) NSString *session;
@property (strong,readonly) NSString *username;

-(id)initWithGuid:(NSString*)userGuid session:(NSString*)session username:(NSString*)username;

@end