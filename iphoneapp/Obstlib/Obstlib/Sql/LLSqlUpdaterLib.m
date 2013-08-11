//
//  LLSqlUpdaterLib.m
//  Obstlib
//
//  Created by Leon Ljunggren on 2012-08-18.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import "LLSqlUpdaterLib.h"
#import "LLSqlHandlerLib.h"
#import "LLUtil.h"

@interface LLSqlUpdaterLib()
{}

@end
@implementation LLSqlUpdaterLib

+(int) buildNumber
{
    return [LLUtil buildNumber];
}

+(void)checkAndDoDatabaseUpdateWithSQLHandler:(LLSqlHandlerLib*)sql buildToResource:(NSMutableDictionary *)buildToResource
{
    int lastBuildNum = [sql getBuildNumber];
    int currentBuildNum = [self buildNumber];
    
    NSLog(@"Prev build num %i current %i", lastBuildNum, currentBuildNum);
    
    if(lastBuildNum < currentBuildNum)
    {
        BOOL didUpdate = NO;
        
        // The keys has to come in order, otherwise dependent updates might come before thier
        // dependency
        NSArray *keys = [buildToResource.allKeys sortedArrayUsingSelector:@selector(compare:)];
        
        for (NSNumber *build in keys) 
        {
            if (lastBuildNum < [build intValue]) 
            {
                NSLog(@"Prev build num %i running update for %i: %@", lastBuildNum, [build intValue], [buildToResource objectForKey:build]);
                
                [self updateWithFilename:[buildToResource objectForKey:build] sqlHandler:sql];
                
                didUpdate = YES;
            }
        }
        
        if(didUpdate)
        {
            // Update complete, save current build number to database so we know not to run update again.
            [sql saveBuildNumber:currentBuildNum];
        }
    }
}

+ (NSArray*) chop:(NSString*)sql
{
    NSMutableArray* list = [[NSMutableArray alloc] init];
    NSMutableString* sb = [[NSMutableString alloc] init];
    BOOL inside = FALSE;
    
    for (int i=0;i<[sql length];i++) 
    {
        if ([sql characterAtIndex:i] == '\n') continue;
        if ([sql characterAtIndex:i] == '\r') continue;
        
        [sb appendFormat:@"%c",[sql characterAtIndex:i]];
        if (!inside) 
        {
            if ([sql characterAtIndex:i] == '\'')
            {
                inside = TRUE;
            }
            else if ([sql characterAtIndex:i] == ';') 
            {
                [sb deleteCharactersInRange:NSMakeRange([sb length]-1,1)];
                [list addObject:sb];
                sb = [[NSMutableString alloc] init];
            }
        } 
        else 
        {
            if ([sql characterAtIndex:i] == '\'')
                inside = FALSE;
            else if ([sql characterAtIndex:i] == '\\') {
                i++;
                [sb appendFormat:@"%c",[sql characterAtIndex:i]];
            }
        }
    }
    return list;
}


+(void)updateWithFilename:(NSString*)filename sqlHandler:(LLSqlHandlerLib*)sql
{
    NSString* file = [[NSBundle mainBundle] pathForResource:filename ofType:@"sql"];
    if (file) 
    {
        NSArray* commands = [self chop:[NSString stringWithContentsOfFile:file encoding:NSASCIIStringEncoding error:NULL]];
        
        for (NSString* command in commands) 
        {
            NSLog(@"%@", command);
            [sql doExecWithCommand:command];
        }
    }
}

@end
