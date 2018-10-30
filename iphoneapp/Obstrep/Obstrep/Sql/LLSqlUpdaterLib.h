//
//  LLSqlUpdaterLib.h
//  Obstlib
//
//  Created by Leon Ljunggren on 2012-08-18.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import <UIKit/UIKit.h>

@class LLSqlHandlerLib;

@interface LLSqlUpdaterLib : NSObject


+ (int) buildNumber;

+ (void)checkAndDoDatabaseUpdateWithSQLHandler:(LLSqlHandlerLib*)sql buildToResource:(NSMutableDictionary *)buildToResource;

@end
