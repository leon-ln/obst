//
//  LLJsonHandler.m
//  Obstlib
//
//  Created by Leon Ljunggren on 2013-02-10.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLJsonHandler.h"

@implementation LLJsonHandler

+(NSInteger)uploadObjects:(NSMutableArray*)objects action:(NSString*)action session:(NSString*)session url:(NSString *)url
{
    NSError *e = nil;
    NSData *data = [NSJSONSerialization dataWithJSONObject:objects options:0 error:&e];
    
    NSString *json = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
    
    return [self doPostWithJson:json action:action session:session url:url];
}

+(BOOL)doHttpRequestWithValidateSession:(NSString*)session url:(NSString *)url responseCode:(NSInteger*)responseCode
{
    NSString *myRequestString = [NSString stringWithFormat:@"&action=validatesession&session=%@", session];
    
    NSString *resp = [self doHTTpRequestWithRequestString:myRequestString url:url responseCode:responseCode];
    
    if([resp length] > 0)
    {
        return YES;
    }
    
    return NO;
}

+(NSString*)doHttpRequestWithUsername:(NSString*)username password:(NSString*)password url:(NSString *)url responseCode:(NSInteger*)responseCode
{
    NSString *myRequestString = [NSString stringWithFormat:@"&action=login&username=%@&password=%@", username, password];
    
    return [self doHTTpRequestWithRequestString:myRequestString url:url responseCode:responseCode];
}

+(NSString*)doHttpRequestWithAction:(NSString*)action index:(int)index session:(NSString*)session url:(NSString *)url responseCode:(NSInteger*)responseCode
{
    NSString *myRequestString = [NSString stringWithFormat:@"&action=%@&session=%@&maxindex=%i", action, session, index];
    
    return [self doHTTpRequestWithRequestString:myRequestString url:url responseCode:responseCode];
}

+(NSString*)doHttpRequestWithAction:(NSString*)action modified:(int64_t)modified session:(NSString*)session url:(NSString *)url responseCode:(NSInteger*)responseCode
{
    NSString *myRequestString = [NSString stringWithFormat:@"&action=%@&session=%@&time=%lli", action, session, modified];
    
    return [self doHTTpRequestWithRequestString:myRequestString url:url responseCode:responseCode];
}

+(NSString*)doHttpRequestWithAction:(NSString*)action session:(NSString*)session url:(NSString *)url responseCode:(NSInteger*)responseCode
{
    NSString *myRequestString = [NSString stringWithFormat:@"&action=%@&session=%@", action, session];
    
    return [self doHTTpRequestWithRequestString:myRequestString url:url responseCode:responseCode];
}

+(NSString*)doHTTpRequestWithRequestString:(NSString*)requestString url:(NSString *)url responseCode:(NSInteger*)responseCode
{
    NSURL *theURL = [NSURL URLWithString:url];
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:theURL cachePolicy:NSURLRequestReloadIgnoringCacheData timeoutInterval:10.0f];
    [theRequest setHTTPMethod:@"POST"];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSData *data = [NSData dataWithBytes: [requestString UTF8String]
                                  length: [requestString lengthOfBytesUsingEncoding:NSUTF8StringEncoding]];
    
    [theRequest setHTTPBody: data];
    
    NSHTTPURLResponse *theResponse = NULL;
    NSError *theError = NULL;
    NSData *theResponseData = [NSURLConnection sendSynchronousRequest:theRequest returningResponse:&theResponse error:&theError];
    NSString *theResponseString = [[NSString alloc] initWithData:theResponseData encoding:NSUTF8StringEncoding];
    
    if(theError)
    {
        *responseCode = theError.code;
        
        // Don't log offline errors
        if(theError.code != -1009)
        {
            NSLog(@"HttpConnectionFailed: %@", theError);
        }
        
        return @"";
    }
    
    *responseCode = [theResponse statusCode];
    
    if(*responseCode != 200)
    {
        NSLog(@"Bad response code %zd for request %@", *responseCode, requestString);
        
        return @"";
    }
    
    return theResponseString;
}

+(NSInteger)doPostWithJson:(NSString *)json action:(NSString *)action session:(NSString *)session url:(NSString *)url
{
    NSURL *theURL = [NSURL URLWithString:url];
    NSMutableURLRequest *theRequest = [NSMutableURLRequest requestWithURL:theURL cachePolicy:NSURLRequestReloadIgnoringCacheData timeoutInterval:10.0f];
    [theRequest setHTTPMethod:@"POST"];
    
    [theRequest setValue:@"application/x-www-form-urlencoded" forHTTPHeaderField:@"Content-Type"];
    
    NSString *myRequestString = [NSString stringWithFormat:@"&action=%@&session=%@&data=%@", action, session, json];
    
    NSData *data = [NSData dataWithBytes: [myRequestString UTF8String]
                                  length: [myRequestString lengthOfBytesUsingEncoding:NSUTF8StringEncoding]];
    
    [theRequest setHTTPBody: data];
    
    NSHTTPURLResponse *theResponse = NULL;
    NSError *theError = NULL;
    
    // Send json post, don't care about the response body
    [NSURLConnection sendSynchronousRequest:theRequest returningResponse:&theResponse error:&theError];
    
    if(theError)
    {
        // Don't log offline errors
        if(theError.code != -1009)
        {
            NSLog(@"HttpConnectionFailed: %@", theError);
        }
        
        return -1;
    }
    
    NSInteger responseStatusCode = [theResponse statusCode];
    
    if(responseStatusCode != 200)
    {
        NSLog(@"Bad response code %tu for request %@", responseStatusCode, myRequestString);
    }
    
    return responseStatusCode;
}

@end
