//
//  LLAppDelegate.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-10.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLAppDelegate.h"
#import "LLNoteHandler.h"
#import "LLSqlHandler.h"
#import "LLQuizHandler.h"
#import "LLCommunicationHandler.h"
#import "DTCoreText.h"

@implementation LLAppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
    [LLNoteHandler handleNotifications];
    
    // Let the device know we want to receive push notifications
//	[[UIApplication sharedApplication] registerForRemoteNotificationTypes:
//     (UIRemoteNotificationTypeBadge | UIRemoteNotificationTypeSound | UIRemoteNotificationTypeAlert)];
    
    [LLSqlHandler shared];
    
    NSLog(@"Launched");
    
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
    NSLog(@"Did enter background");
}

- (void)applicationWillEnterForeground:(UIApplication *)application
{
    // Called as part of the transition from the background to the inactive state; here you can undo many of the changes made on entering the background.
    NSLog(@"Will Enter Foreground");
}

- (void)applicationDidBecomeActive:(UIApplication *)application
{
    // Restart any tasks that were paused (or not yet started) while the application was inactive. If the application was previously in the background, optionally refresh the user interface.
    [LLNoteHandler handleNotifications];
    
    if([[LLCommunicationHandler shared] isLoggedIn])
    {
        // Load any new quizes that might have come
        BOOL success = [[LLQuizHandler shared] updateQuizzes];
        
        if(!success)
        {
            [self showQuizError];
        }
    }
    
    NSLog(@"Did become active");
}

-(void)showQuizError
{
    UIAlertView *myAlertView = [[UIAlertView alloc] initWithTitle:@"No new quiz" message:@"Sorry, there's no new quiz to be found. If your device is not connected to the net you can connect it and restart this app to try again." delegate:nil cancelButtonTitle:@"Close" otherButtonTitles: nil];
    
    [myAlertView setAlertViewStyle:UIAlertViewStyleDefault];
    [myAlertView show];
}

- (void)applicationWillTerminate:(UIApplication *)application
{
    // Called when the application is about to terminate. Save data if appropriate. See also applicationDidEnterBackground:.
    NSLog(@"Will terminate");
}

- (void)application:(UIApplication *)app didReceiveLocalNotification:(UILocalNotification *)localNotification
{
    [LLNoteHandler handleNotifications];
}

- (void)application:(UIApplication*)application didRegisterForRemoteNotificationsWithDeviceToken:(NSData*)deviceToken
{
	NSLog(@"Token: %@", deviceToken);
}

- (void)application:(UIApplication*)application didFailToRegisterForRemoteNotificationsWithError:(NSError*)error
{
	NSLog(@"Failed to get token, error: %@", error);
}

@end
