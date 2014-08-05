//
//  LLCandidateCaseProcedure.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-21.
//
//

#import "LLCandidateCaseProcedure.h"
#import "LLDbCandidateCaseProcedure.h"
#import "LLDbCandidateCaseProcedureOption.h"
#import "LLDbCandidateCaseProcedureGlobal.h"
#import "LLUtil.h"
#import "LLSqlHandler.h"
#import "LLCommunicationHandler.h"


@implementation LLCandidateCaseProcedure

@synthesize globalRating = _globalRating, options = _options, skipped = _skipped;

-(void)setRowAnswerWithIndex:(int)index answer:(int)answer
{
    [_options setObject:[NSNumber numberWithInt:answer] atIndexedSubscript:index];
}

-(void)setRowSelectedWithIndex:(int)index
{
    [self setRowAnswerWithIndex:index answer:1];
}

-(void)setRowDeselectedWithIndex:(int)index
{
    [self setRowAnswerWithIndex:index answer:0];
}

-(int)getTotalGlobal
{
    int tot = 0;
    
    for(NSNumber *num in self.globalRating)
    {
        tot += num.integerValue;
    }
    
    return tot;
}

-(int)getTotalOptions
{
    int tot = 0;
    
    for(NSNumber *num in self.options)
    {
        tot += num.integerValue;
    }
    
    return tot;
}

-(void)skipped:(int)skipped sessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId caseProcedureId:(int)caseProcedureId
{
    int64_t now = [LLUtil getCurrentTimeInMilliseconds];
    
    LLDbCandidateCaseProcedure *cc = [[LLDbCandidateCaseProcedure alloc] initWithSessionId:sessionId candidateGuid:candidateGuid operatorId:operatorId caseProcedureId:caseProcedureId modified:now synced:0 skipped:skipped];
    
    [[LLSqlHandler shared] saveCandidateCaseProcedure:cc];
}

-(void)saveWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId caseProcedureId:(int)caseProcedureId
{
    int64_t now = [LLUtil getCurrentTimeInMilliseconds];
    
    LLDbCandidateCaseProcedure *cc = [[LLDbCandidateCaseProcedure alloc] initWithSessionId:sessionId candidateGuid:candidateGuid operatorId:operatorId caseProcedureId:caseProcedureId modified:now synced:0 skipped:self.skipped];
    
    [[LLSqlHandler shared] saveCandidateCaseProcedure:cc];
    
    for (int i = 0; i < 6; i++)
    {
        NSNumber *num = [self.globalRating objectAtIndex:i];
        
        LLDbCandidateCaseProcedureGlobal *gc = [[LLDbCandidateCaseProcedureGlobal alloc] initWithSessionId:sessionId candidateGuid:candidateGuid operatorId:operatorId caseProcedureId:caseProcedureId ratingIndex:i answer:num.integerValue synced:0];
        
        [[LLSqlHandler shared] saveCandidateCaseProcedureGlobal:gc];
    }
    
    for (int i = 0; i < [self.options count]; i++)
    {
        NSNumber *num = [self.options objectAtIndex:i];
        
        LLDbCandidateCaseProcedureOption *oc = [[LLDbCandidateCaseProcedureOption alloc] initWithSessionId:sessionId candidateGuid:candidateGuid operatorId:operatorId caseProcedureId:caseProcedureId optionId:i answer:num.integerValue synced:0];
        
        [[LLSqlHandler shared] saveCandidateCaseProcedureOption:oc];
    }
}

-(id)initWithGlobalRating:(NSMutableArray*)globalRating options:(NSMutableArray*)options skipped:(int)skipped
{
    if(self = [super init])
    {
        _globalRating = globalRating;
        _options = options;
        _skipped = skipped;
    }
    
    return self;
}

-(id)initWithOptionsSize:(int)optionsSize
{
    if(self = [super init])
    {
        _globalRating = [[NSMutableArray alloc] initWithCapacity:6];
        
        for (int i = 0; i < 6; i++)
        {
            [_globalRating addObject:[NSNumber numberWithInt:-1]];
        }
        
        _options = [[NSMutableArray alloc] initWithCapacity:optionsSize];
        
        for (int i = 0; i < optionsSize; i++)
        {
            [_options addObject:[NSNumber numberWithInt:0]];
        }
    }
    
    return self;
}

-(NSString*)description
{
    return [NSString stringWithFormat:@"globalRating=%@, options=%@", self.globalRating, self.options];
}

@end
