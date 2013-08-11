//
//  LLTranslationTable.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-09.
//  Copyright (c) 2012 2L Consulting. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface LLTranslationTable : NSObject {
    NSArray *stations;
    NSArray *positions;
}

@property (nonatomic, retain) NSArray *stations;
@property (nonatomic, retain) NSArray *positions;
@property (nonatomic, retain) NSArray *longPositions;

+ (id)shared;

- (NSString*)stationIndexToString:(int)index;
- (NSString*)positionIndexToString:(int)index;
- (NSString*)longPositionIndexToString:(int)index;

@end
