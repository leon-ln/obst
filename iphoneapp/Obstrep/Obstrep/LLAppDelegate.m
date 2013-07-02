//
//  LLAppDelegate.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-08.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import "LLAppDelegate.h"
#import "LLCandidatesViewController.h"
#import "LLCandidateCaseHead.h"
#import "LLCandidate.h"
#import "LLCommunicationHandler.h"
#import "LLSqlHandler.h"

@implementation LLAppDelegate

@synthesize window = _window;

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
    NSLog(@"Launching");
   
    return YES;
}
							
- (void)applicationWillResignActive:(UIApplication *)application
{
    // Sent when the application is about to move from active to inactive state. This can occur for certain types of temporary interruptions (such as an incoming phone call or SMS message) or when the user quits the application and it begins the transition to the background state.
    // Use this method to pause ongoing tasks, disable timers, and throttle down OpenGL ES frame rates. Games should use this method to pause the game.
    NSLog(@"Will Resign Active");
}

- (void)applicationDidEnterBackground:(UIApplication *)application
{
    // Use this method to release shared resources, save user data, invalidate timers, and store enough application state information to restore your application to its current state in case it is terminated later. 
    // If your application supports background execution, this method is called instead of applicationWillTerminate: when the user quits.
    NSLog(@"Did Enter Background");
}

- (void)applicationWillEnterForeground:(UIApplication *)application
{
    NSLog(@"Will Enter Foreground");
}

- (void)applicationDidBecomeActive:(UIApplication *)application
{
    // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
    NSLog(@"Did Become Active");

}

- (void)applicationWillTerminate:(UIApplication *)application
{
    // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
    
    // Close and clean up the dataase connections
    [[LLSqlHandler shared] close];
    
    NSLog(@"Will terminate");
}

@end
