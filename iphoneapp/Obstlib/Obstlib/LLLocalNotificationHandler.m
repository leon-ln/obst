//
//  LLLocalNotificationHandler.m
//  Obstlib
//
//  Created by Leon Ljunggren on 2013-02-10.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "LLLocalNotificationHandler.h"


@implementation LLLocalNotificationHandler

@synthesize badgeCount = _badgeCount;

- (void) scheduleNotificationOn:(NSDate*) fireDate
                           text:(NSString*) alertText
                         action:(NSString*) alertAction
                          sound:(NSString*) soundfileName
                    launchImage:(NSString*) launchImage
                        andInfo:(NSDictionary*) userInfo
{
	UILocalNotification *localNotification = [[UILocalNotification alloc] init];
    localNotification.fireDate = fireDate;
    localNotification.timeZone = [NSTimeZone defaultTimeZone];
    
    localNotification.alertBody = alertText;
    localNotification.alertAction = alertAction;
    
	if(soundfileName == nil)
	{
		localNotification.soundName = UILocalNotificationDefaultSoundName;
	}
	else
	{
		localNotification.soundName = soundfileName;
	}
    
	localNotification.alertLaunchImage = launchImage;
    
	self.badgeCount ++;
    localNotification.applicationIconBadgeNumber = self.badgeCount;
    localNotification.userInfo = userInfo;
    
	// Schedule it with the app
    [[UIApplication sharedApplication] scheduleLocalNotification:localNotification];
}

- (void) handleReceivedNotification:(UILocalNotification*) thisNotification
{
	[self clearBadgeCount];
}

- (void) cancelAllNotifications
{
    UIApplication* app = [UIApplication sharedApplication];
    NSArray*    oldNotifications = [app scheduledLocalNotifications];
    
    if ([oldNotifications count] > 0){
        [app cancelAllLocalNotifications];
    }
}

- (void) clearBadgeCount
{
	self.badgeCount = 0;
	[UIApplication sharedApplication].applicationIconBadgeNumber = self.badgeCount;
}

- (void) decreaseBadgeCountBy:(int) count
{
	self.badgeCount -= count;
    
	if(self.badgeCount < 0) {
        self.badgeCount = 0;
    }
    
	[UIApplication sharedApplication].applicationIconBadgeNumber = self.badgeCount;
}

#pragma mark Singleton Methods

+ (id)shared
{
    static LLLocalNotificationHandler *sharedLNH = nil;
    static dispatch_once_t onceToken;
    
    dispatch_once(&onceToken, ^{
        sharedLNH = [[self alloc] init];
    });
    
    return sharedLNH;
}

- (id)init
{
    if (self = [super init])
    {
        // Init code here
    }
    
    return self;
}

- (void)dealloc {
    // Should never be called, but just here for clarity really.
}

@end
