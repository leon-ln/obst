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
#import "LLUtil.h"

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

    int64_t loadNow = [LLUtil getCurrentTimeInMilliseconds];
    int64_t timeTaken;
    int64_t start = [LLUtil getCurrentTimeInMilliseconds];
    
    int hospitalId = [[LLCommunicationHandler shared] getCurrentHospitalId];
    
    timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
    NSLog(@"Loaded current hospital id %lld", timeTaken);
    start = [LLUtil getCurrentTimeInMilliseconds];
    
    self.candidates = [[LLSqlHandler shared] getCandidatesWithOnlyUnSynced:false hospitalId:hospitalId];
    
    timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
    NSLog(@"Loaded candidates with only un synced %lld", timeTaken);
    start = [LLUtil getCurrentTimeInMilliseconds];
    
    self.operators = [[LLSqlHandler shared] getOperatorsForHospitalId:hospitalId];
    
    timeTaken = [LLUtil getCurrentTimeInMilliseconds] - start;
    NSLog(@"Loaded operators for hospital id %lld", timeTaken);
    
    timeTaken = [LLUtil getCurrentTimeInMilliseconds] - loadNow;
    NSLog(@"Loaded total %lld", timeTaken);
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
