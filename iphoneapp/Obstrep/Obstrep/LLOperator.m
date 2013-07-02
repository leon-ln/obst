//
//  LLOperator.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-17.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import "LLOperator.h"

@implementation LLOperator

@synthesize operatorId=_operatorId, firstname=_firstname, lastname=_lastname, hospitalId=_hospitalId;

-(id)initWithOperatorId:(int)operatorId firstname:(NSString *)firstname lastname:(NSString *)lastname hospitalId:(int)hospitalId
{
    if (self = [super init]) {
        self.operatorId = operatorId;
        self.firstname = firstname;
        self.lastname = lastname;
        self.hospitalId = hospitalId;
    }
    
    return self;
}

@end
