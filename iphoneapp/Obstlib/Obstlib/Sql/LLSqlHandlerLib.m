//
//  LLSqlHandlerLib.m
//  Obstlib
//
//  Created by Leon Ljunggren on 2012-08-12.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import <sqlite3.h>

#import "LLSqlHandlerLib.h"
#import "LLSqlUpdaterLib.h"

@implementation LLSqlHandlerLib

-(NSString*)getDatabasePath
{
    return dbPath;
}

-(void)saveBuildNumber:(int)buildnum
{
    sqlite3_stmt *stmt=nil;
    
    //insert
    NSString *sql = @"INSERT OR REPLACE INTO BuildNumber(forceone, buildnumber) VALUES(1,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK) 
    {
        sqlite3_bind_int(stmt, 1, buildnum);

        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"could not insert buildnum: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}

-(int)getBuildNumber
{
	int buildnum = INT32_MIN;
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select buildnumber from BuildNumber";
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK) 
    {
        // Loop through the results and add them to the feeds array
        if(sqlite3_step(compiledStatement) == SQLITE_ROW) 
        {
            buildnum = sqlite3_column_int(compiledStatement, 0);
        }
    }
    else
    {
        NSLog(@"Database error when getBuildNumber: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return buildnum;
}

-(void)saveLastPull:(int64_t)lastPull
{
    sqlite3_stmt *stmt=nil;
    
    NSString *sql = @"INSERT OR REPLACE INTO LastPull(forceone, lastpull) VALUES(1,?)";
    
    if(sqlite3_prepare_v2(database,[sql UTF8String], -1, &stmt, NULL) == SQLITE_OK)
    {
        sqlite3_bind_int64(stmt, 1, lastPull);
        
        
        if (sqlite3_step(stmt) == SQLITE_DONE) {
        }
        else {
            NSLog(@"could not insert buildnum: %s\n", sqlite3_errmsg(database));
        }
        
    }
    else {
        NSLog(@"could not prepare statement: %s\n", sqlite3_errmsg(database));
    }
    
    sqlite3_finalize(stmt);
}

-(int64_t)getLastPull
{
	int64_t buildnum = INT64_MIN;
    
    // Setup the SQL Statement and compile it for faster access
    const char *sqlStatement = "select lastpull from LastPull";
    sqlite3_stmt *compiledStatement;
    if(sqlite3_prepare_v2(database, sqlStatement, -1, &compiledStatement, NULL) == SQLITE_OK)
    {
        // Loop through the results and add them to the feeds array
        if(sqlite3_step(compiledStatement) == SQLITE_ROW)
        {
            buildnum = sqlite3_column_int64(compiledStatement, 0);
        }
    }
    else
    {
        NSLog(@"Database error when getLastPull: %s", sqlite3_errmsg(database));
    }
    
    // Release the compiled statement from memory
    sqlite3_finalize(compiledStatement);
    
    return buildnum;
}

-(int)doExecWithCommand:(NSString*)command
{
    char *errorMsg = NULL;
    int res = SQLITE_ERROR;
    
    res = sqlite3_exec(database, [command UTF8String], NULL, NULL, &errorMsg);
    
    if (res != SQLITE_OK)
    {
        NSLog(@"sqlite3_exec: %s", errorMsg);
        sqlite3_free(errorMsg);
        return res;
    }

    return res;
}

-(void) checkAndCreateDatabaseWithName:(NSString*)name updateResources:(NSMutableDictionary *)updateResources
{
    // Setup some globals
    dbName = name;
    
    // Get the path to the documents directory and append the databaseName
    NSArray *documentPaths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    NSString *documentsDir = [documentPaths objectAtIndex:0];
    dbPath = [documentsDir stringByAppendingPathComponent:dbName];
    
    NSLog(@"Path: %@",dbPath);
    
    // For some configs the database will already be started, but we need it to not be for the
    // configuration to work, so shut it off.
    sqlite3_shutdown();
    
    // Configure sqlite for multi threading
    if (sqlite3_config(SQLITE_CONFIG_SERIALIZED) == SQLITE_OK) {
        NSLog(@"Can now use sqlite on multiple threads, using the same connection");
    }
    
    // Start database again
    sqlite3_initialize();
              
    // Check if the SQL database has already been saved to the users phone, if not then copy it over
    BOOL success;
    
    // Create a FileManager object, we will use this to check the status
    // of the database and to copy it over if required
    NSFileManager *fileManager = [NSFileManager defaultManager];
    
    // Check if the database has already been created in the users filesystem
    success = [fileManager fileExistsAtPath:dbPath];
    
    // If the database already exists then return without doing anything
    if(!success)
    {
        // If not then proceed to copy the database from the application to the users filesystem
        
        // Get the path to the database in the application package
        NSString *databasePathFromApp = [[[NSBundle mainBundle] resourcePath] stringByAppendingPathComponent:dbName];
        
        // Copy the database from the package to the users filesystem
        [fileManager copyItemAtPath:databasePathFromApp toPath:dbPath error:nil];
    }
    
    // Open a connection to the database and keep that one open for the duration of the program
    if(sqlite3_open([dbPath UTF8String], &database) == SQLITE_OK) 
    {
        NSLog(@"Database connection opened");
    }
    else {
        NSLog(@"Failed to open database connection");
    }
    
    if(!success)
    {
        // If we did copy in the new database, save the current build number
        [self saveBuildNumber:[LLSqlUpdaterLib buildNumber]];
    }
    else {
        // This was not the first time we ran the program, check (and if so perform)
        // if the database needs to be updated
        [LLSqlUpdaterLib checkAndDoDatabaseUpdateWithSQLHandler:self buildToResource:updateResources];
    }
}

-(void)close
{
    sqlite3_close(database);
    sqlite3_shutdown();
}

@end
