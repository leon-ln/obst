//
//  LLCurrentUser.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-15.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import "LLCurrentUser.h"

@implementation LLCurrentUser

@synthesize operatorId = _operatorId, hospitalId = _hospitalId, session = _session, persistent = _persistent;

-(id) initWithOperatorId:(int)operatorId hospitalId:(int)hospitalId session:(NSString *)session persistent:(int)persistent
{
    if(self = [super init])
    {
        self.operatorId = operatorId;
        self.hospitalId = hospitalId;
        self.session = session;
        self.persistent = persistent;
    }
    
    return self;
}
@end
