//
//  LLCommunicationHandler.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-13.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import <UIKit/UIKit.h>

@class LLCurrentUser;

@interface LLCommunicationHandler : NSObject

+ (id)shared;

-(int)getCurrentHospitalId;

-(int)getCurrentOperatorId;

-(BOOL)isLoggedIn;

-(BOOL)loginWithUsername:(NSString*)username password:(NSString*)password responseCode:(NSInteger*)responseCode;

-(BOOL)haveConnection;

-(void)pushSync;

-(void)syncData;
-(void)asyncData;

-(void)asyncDataWithCallback:(void (^)(void))callback;

@end
