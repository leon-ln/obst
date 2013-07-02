//
//  LLCurrentUser.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-14.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLCurrentUser.h"

@implementation LLCurrentUser

@synthesize userGuid = _userGuid, session = _session, username = _username;

-(id)initWithGuid:(NSString*)userGuid session:(NSString*)session username:(NSString*)username;
{
    if(self = [super init])
    {
        _userGuid = userGuid;
        _username = username;
        _session = session;
    }
    
    return self;
}
@end