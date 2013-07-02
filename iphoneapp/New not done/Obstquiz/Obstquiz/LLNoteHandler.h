//
//  LLNoteHandler.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-24.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface LLNoteHandler : NSObject

+(void)schedlueNotifications;
+(void)cancelReminder;
+(void)handleNotifications;
+(NSDate*)getAddDateForDate:(NSDate*)date;

@end
