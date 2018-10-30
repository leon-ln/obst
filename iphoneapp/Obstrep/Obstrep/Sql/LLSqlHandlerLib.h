//
//  LLSqlHandlerLib.h
//  Obstlib
//
//  Created by Leon Ljunggren on 2012-08-12.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <sqlite3.h>

@interface LLSqlHandlerLib : NSObject
{
    @protected
    NSString *dbName;
    NSString *dbPath;
    sqlite3 *database;
}

-(NSString*)getDatabasePath;

-(void)saveBuildNumber:(int)buildnum;
-(int)getBuildNumber;

-(void)saveLastPull:(int64_t)lastPull;
-(int64_t)getLastPull;

-(int)doExecWithCommand:(NSString*)command;

-(void) checkAndCreateDatabaseWithName:(NSString*)name updateResources:(NSMutableDictionary *)updateResources;

-(void)close;

@end
