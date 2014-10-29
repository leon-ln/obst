//
//  LLJsonHandler.h
//  Obstlib
//
//  Created by Leon Ljunggren on 2013-02-10.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface LLJsonHandler : NSObject

+(NSInteger)uploadObjects:(NSMutableArray*)objects action:(NSString*)action session:(NSString*)session url:(NSString *)url;

+(NSString*)doHttpRequestWithUsername:(NSString*)username password:(NSString*)password url:(NSString *)url;

+(BOOL)doHttpRequestWithValidateSession:(NSString*)session url:(NSString *)url;

+(NSString*)doHttpRequestWithAction:(NSString*)action index:(int)index session:(NSString*)session url:(NSString *)url;

+(NSString*)doHttpRequestWithAction:(NSString*)action modified:(int64_t)modified session:(NSString*)session url:(NSString *)url;

+(NSString*)doHttpRequestWithAction:(NSString*)action session:(NSString*)session url:(NSString *)url;

+(NSString*)doHTTpRequestWithRequestString:(NSString*)requestString url:(NSString *)url;

+(NSInteger)doPostWithJson:(NSString *)json action:(NSString *)action session:(NSString *)session url:(NSString *)url;

@end
