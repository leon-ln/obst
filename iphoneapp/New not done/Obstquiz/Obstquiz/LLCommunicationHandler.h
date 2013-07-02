//
//  LLCommunicationHandler.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-14.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <Foundation/Foundation.h>

@interface LLCommunicationHandler : NSObject

+ (id)shared;

-(BOOL)isLoggedIn;

-(NSString*)currentUsername;

-(NSString*)currentUserGuid;

-(BOOL)loginWithUsername:(NSString*)username password:(NSString*)password;

-(void)pushSync;

-(void)syncData;
-(void)asyncData;

@end
