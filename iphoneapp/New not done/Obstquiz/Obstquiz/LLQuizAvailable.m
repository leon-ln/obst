//
//  LLQuizAvailable.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-15.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLQuizAvailable.h"

@implementation LLQuizAvailable

@synthesize quizId = _quizId, userGuid = _userGuid, dateavailable = _dateavailable, synced = _synced;

-(id) initWithQuizId:(int)quizId userGuid:(NSString*)userGuid dateavailable:(int64_t)dateavailable synced:(int)synced
{
    if (self = [super init])
    {
        _quizId = quizId;
        _userGuid = userGuid;
        _dateavailable = dateavailable;
        _synced = synced;
    }
    
    return self;
}

-(NSString*)description
{
    return [NSString stringWithFormat:@"quizId=%i, userGuid=%@, dateavailable=%lli, synced=%i", self.quizId,self.userGuid,self.dateavailable, self.synced];
}

@end
