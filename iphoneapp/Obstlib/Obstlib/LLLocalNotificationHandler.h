//
//  LLLocalNotificationHandler.h
//  Obstlib
//
//  Created by Leon Ljunggren on 2013-02-10.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface LLLocalNotificationHandler : NSObject

@property (assign) int badgeCount;

+ (id)shared;

- (void) scheduleNotificationOn:(NSDate*) fireDate
                           text:(NSString*) alertText
                         action:(NSString*) alertAction
                          sound:(NSString*) soundfileName
                    launchImage:(NSString*) launchImage
                        andInfo:(NSDictionary*) userInfo;

- (void) handleReceivedNotification:(UILocalNotification*) thisNotification;

- (void) cancelAllNotifications;

@end
