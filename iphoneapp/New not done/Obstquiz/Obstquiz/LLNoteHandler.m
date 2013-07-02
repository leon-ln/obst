//
//  LLNoteHandler.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-24.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLNoteHandler.h"
#import "LLLocalNotificationHandler.h"

@implementation LLNoteHandler

/*
 * Private helper
 */
+(void)schedlueNewQuizOnDate:(NSDate*)date
{
    [[LLLocalNotificationHandler shared] scheduleNotificationOn:date text:@"There's a new weekly quiz waiting for you" action:@"View" sound:nil launchImage:nil andInfo:nil];
}

/*
 * Private helper
 */
+(void)schedlueReminderOnDate:(NSDate*)date
{
    [[LLLocalNotificationHandler shared] scheduleNotificationOn:date text:@"Is there a doctor in the house? There's an unanswered quiz to take." action:@"View" sound:nil launchImage:nil andInfo:nil];
}

+(void)schedlueNotifications
{
    NSDate *date = [LLNoteHandler getAlertDate];
    
    //[[LLLocalNotificationHandler shared] cancelAllNotifications];
    
    [LLNoteHandler schedlueNewQuizOnDate:date];
    
    NSTimeInterval threeDays = 60*60*24*3;
    
    NSDate *reminderDate = [NSDate dateWithTimeInterval:threeDays sinceDate:[NSDate date]];
    
    NSLog(@"New quiz note at %@ reminder at %@",date,reminderDate);
    
    [LLNoteHandler schedlueReminderOnDate:reminderDate];
}

+(void)cancelReminder
{    
    NSDate *date = [LLNoteHandler getAlertDate];
    
    [[LLLocalNotificationHandler shared] cancelAllNotifications];
    
    [LLNoteHandler schedlueNewQuizOnDate:date];
}

+(void)handleNotifications
{
    [[LLLocalNotificationHandler shared] handleReceivedNotification:nil];
}

/*
 * Private helper
 */
+(NSDateComponents*)getDateComponentsForDate:(NSDate*)date
{
    NSCalendar *gregorian = [[NSCalendar alloc] initWithCalendarIdentifier:NSGregorianCalendar];
    NSDateComponents *comp = [gregorian components:NSYearCalendarUnit | NSWeekCalendarUnit | NSHourCalendarUnit | NSMinuteCalendarUnit | NSSecondCalendarUnit fromDate:date];
    [comp setWeekday:2];
    [comp setWeek: [comp week]];
    [comp setHour:13];
    [comp setMinute:0];
    [comp setSecond:0];
    
    return comp;
}

+(NSDate*)getAddDateForDate:(NSDate*)date
{
    NSCalendar *gregorian = [[NSCalendar alloc] initWithCalendarIdentifier:NSGregorianCalendar];
    NSDateComponents *comp = [LLNoteHandler getDateComponentsForDate:date];
    
    NSDate *resultDate = [gregorian dateFromComponents:comp];
    
    if([resultDate compare:date] == NSOrderedDescending)
    {
        [comp setWeek: [comp week]-1];
        resultDate = [gregorian dateFromComponents:comp];
    }
    
    return resultDate;
}

/*
 * Private helper
 */
+(NSDate*)getAlertDate
{
    NSDate *now = [NSDate date];
    NSCalendar *gregorian = [[NSCalendar alloc] initWithCalendarIdentifier:NSGregorianCalendar];
    NSDateComponents *comp = [LLNoteHandler getDateComponentsForDate:now];
    
    NSDate *resultDate = [gregorian dateFromComponents:comp];
    
    if([resultDate compare:now] == NSOrderedAscending)
    {
        [comp setWeek: [comp week]+1];
        resultDate = [gregorian dateFromComponents:comp];
    }
    
    return resultDate;
}


@end
