//
//  LLViewData.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-11.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import <UIKit/UIKit.h>

@class LLCandidate;

@interface LLViewData : NSObject

@property (nonatomic, retain) NSMutableArray *candidates;
@property (nonatomic, retain) NSMutableDictionary *operators;
//@property (assign) BOOL loggedin;

+ (id)shared;

-(void)addCandidate:(LLCandidate*)cand;
-(NSString*)getOperatorNameFromIndex:(int)index;

-(void)loadData;

@end
