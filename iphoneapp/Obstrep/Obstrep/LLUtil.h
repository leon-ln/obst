//
//  LLUtil.h
//  Obstlib
//
//  Created by Leon Ljunggren on 2013-02-10.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface LLUtil : NSObject

+(int) buildNumber;

+ (NSString *)getUUID;

+ (int64_t)getCurrentTimeInMilliseconds;

+(NSString*)spyOnLogWithApplicationName:(NSString*)appName;

+(CGFloat)heightForRowWithText:(NSString *)cellText font:(UIFont*)cellFont;

+(CGFloat)heightForRowWithText:(NSString *)cellText font:(UIFont*)cellFont groupedCells:(BOOL)groupedCells;

@end
