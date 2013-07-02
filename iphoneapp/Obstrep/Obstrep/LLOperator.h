//
//  LLOperator.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-17.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface LLOperator : NSObject

@property (assign) int operatorId;
@property (strong) NSString *firstname;
@property (strong) NSString *lastname;
@property (assign) int hospitalId;

-(id)initWithOperatorId:(int)operatorId firstname:(NSString*)firstname lastname:(NSString*)lastname hospitalId:(int)hospitalId;

@end
