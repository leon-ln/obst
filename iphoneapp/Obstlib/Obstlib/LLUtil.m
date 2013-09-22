//
//  LLUtil.m
//  Obstlib
//
//  Created by Leon Ljunggren on 2013-02-10.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//
#import <asl.h>
#import <UIKit/UIKit.h>
#import "LLUtil.h"

@implementation LLUtil

+(int) buildNumber
{
    NSString *build = [[[NSBundle mainBundle] infoDictionary] objectForKey:@"CFBundleVersion"];
    return [build intValue];
}

+ (NSString *)getUUID
{
    CFUUIDRef theUUID = CFUUIDCreate(NULL);
    CFStringRef string = CFUUIDCreateString(NULL, theUUID);
    CFRelease(theUUID);
    return (__bridge_transfer NSString *)string;
}

+ (int64_t)getCurrentTimeInMilliseconds
{
    return (int64_t)([[NSDate date] timeIntervalSince1970] * 1000);
}

+(NSString*)spyOnLogWithApplicationName:(NSString*)appName
{
    NSMutableString *res = [NSMutableString stringWithCapacity:0];
    aslmsg q, m;
    int i;
    const char *key, *val;
    
    q = asl_new(ASL_TYPE_QUERY);
    asl_set_query(q, ASL_KEY_SENDER, [appName UTF8String], ASL_QUERY_OP_EQUAL);
    
    aslresponse r = asl_search(NULL, q);
    while (NULL != (m = aslresponse_next(r)))
    {
        NSMutableDictionary *tmpDict = [NSMutableDictionary dictionary];
        
        for (i = 0; (NULL != (key = asl_key(m, i))); i++)
        {
            NSString *keyString = [NSString stringWithUTF8String:(char *)key];
            
            val = asl_get(m, key);
            
            NSString *string = [NSString stringWithUTF8String:val];
            [tmpDict setObject:string forKey:keyString];
        }
        
        [res appendString:[NSString stringWithFormat:@"%@",tmpDict]];
    }
    aslresponse_free(r);
    
    return res;
}

+(CGFloat)heightForRowWithText:(NSString *)cellText font:(UIFont*)cellFont
{
    return [LLUtil heightForRowWithText:cellText font:cellFont groupedCells:YES];
}

+(CGFloat)heightForRowWithText:(NSString *)cellText font:(UIFont*)cellFont groupedCells:(BOOL)groupedCells
{
    CGFloat width = [LLUtil getScreenFrameForCurrentOrientation].size.width;
    
    if (groupedCells) {
        // the grouped table inset is 20px on
        // the iPhone and 90px on the iPad
        BOOL iPad = [UIDevice currentDevice].userInterfaceIdiom == UIUserInterfaceIdiomPhone;
        width -= iPad ? 40.0f : 90.0f;
    }
    
    
    CGSize constraintSize = CGSizeMake(width, MAXFLOAT);
    CGSize labelSize = [cellText sizeWithFont:cellFont constrainedToSize:constraintSize lineBreakMode:NSLineBreakByWordWrapping];
    
    return labelSize.height + 20;
}

+(CGRect)getScreenFrameForCurrentOrientation {
    return [self getScreenFrameForOrientation:[UIApplication sharedApplication].statusBarOrientation];
}

+(CGRect)getScreenFrameForOrientation:(UIInterfaceOrientation)orientation {
    
    UIScreen *screen = [UIScreen mainScreen];
    CGRect fullScreenRect = screen.bounds;
    BOOL statusBarHidden = [UIApplication sharedApplication].statusBarHidden;
    
    //implicitly in Portrait orientation.
    if(orientation == UIInterfaceOrientationLandscapeRight || orientation == UIInterfaceOrientationLandscapeLeft){
        CGRect temp = CGRectZero;
        temp.size.width = fullScreenRect.size.height;
        temp.size.height = fullScreenRect.size.width;
        fullScreenRect = temp;
    }
    
    if(!statusBarHidden){
        CGFloat statusBarHeight = 20;//Needs a better solution, FYI statusBarFrame reports wrong in some cases..
        fullScreenRect.size.height -= statusBarHeight;
    }
    
    return fullScreenRect;
}

@end
