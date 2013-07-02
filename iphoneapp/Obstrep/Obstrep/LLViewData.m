//
//  LLViewData.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-11.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import "LLViewData.h"
#import "LLCandidate.h"
#import "LLSqlHandler.h"
#import "LLOperator.h"
#import "LLCommunicationHandler.h"

@implementation LLViewData

@synthesize candidates, operators;//, loggedin;

-(void)addCandidate:(LLCandidate*)cand
{
    [candidates addObject:cand];
}

-(NSString*)getOperatorNameFromIndex:(int)index
{
    NSLog(@"Operator: %i", index);
    
    LLOperator *op = [operators objectForKey:[NSNumber numberWithInt:index]];
    
    if(op)
    {
        NSLog(@"Operator name: %@", [NSString stringWithFormat:@"%@ %@", op.firstname, op.lastname]);
        return [NSString stringWithFormat:@"%@ %@", op.firstname, op.lastname];
    }
    
    return @"";
}

-(void)loadData
{
    NSLog(@"Loading data");

    int hospitalId = [[LLCommunicationHandler shared] getCurrentHospitalId];
    self.candidates = [[LLSqlHandler shared] getCandidatesWithOnlyUnSynced:false hospitalId:hospitalId];
    self.operators = [[LLSqlHandler shared] getOperatorsForHospitalId:hospitalId];

}

#pragma mark Singleton Methods

+ (id)shared {
    static LLViewData *sharedVD = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedVD = [[self alloc] init];
    });
    return sharedVD;
}

- (id)init 
{
    if (self = [super init]) 
    {
        [self loadData];
    }
    
    return self;
}

- (void)dealloc {
    // Should never be called, but just here for clarity really.
}


@end
