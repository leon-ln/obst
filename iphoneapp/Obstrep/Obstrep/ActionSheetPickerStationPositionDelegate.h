//
//  ActionSheetPickerCustomPickerDelegate.h
//  ActionSheetPicker
//
//  Created by  on 13/03/2012.
//  Copyright (c) 2012 Club 15CC. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "ActionSheetPicker.h"

@interface ActionSheetPickerStationPositionDelegate : NSObject <ActionSheetCustomPickerDelegate>
{
    NSArray *stations;
    NSArray *positions;
}

@property (nonatomic, strong) NSString *strSelectedStation;
@property (nonatomic, strong) NSString *strSelectedPosition;

@property (assign) int selectedStation;
@property (assign) int selectedPosition;

- (id)initWithStation:(int)station position:(int)position;

@end
