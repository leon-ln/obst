//
//  LLCandidate.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-08.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import "LLCandidate.h"

@implementation LLCandidate

@synthesize firstname = _firstname, lastname = _lastname, hospitalId = _hospitalId, synced=_synced;
@synthesize guid = _guid, lastActive = _lastActive;

-   (id)initWithFirstname:(NSString*)firstname lastname:(NSString*)lastname guid:(NSString*)guid hospitalId:(int)hospitalId synced:(int)synced lastActive:(int64_t)lastActive
{
    if((self = [super init])) {
        self.firstname = firstname;
        self.lastname = lastname;
        self.guid = guid;
        self.hospitalId = hospitalId;
        self.synced = synced;
        self.lastActive = lastActive;
    }
    
    return self;
}

- (NSComparisonResult)compareAlpha:(LLCandidate*)other 
{
    NSString *fullName = [[NSString stringWithFormat:@"%@ %@", self.firstname, self.lastname] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSString *otherFullname = [[NSString stringWithFormat:@"%@ %@", other.firstname, other.lastname] stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    
    return [fullName caseInsensitiveCompare:otherFullname];
}

- (NSComparisonResult)comparePrio:(LLCandidate*)other 
{
    if(self.lastActive < other.lastActive)
    {
        return NSOrderedAscending;
    }
    else if(self.lastActive > other.lastActive)
    {
        return NSOrderedDescending;
    }
    
    return NSOrderedSame;
}

@end
