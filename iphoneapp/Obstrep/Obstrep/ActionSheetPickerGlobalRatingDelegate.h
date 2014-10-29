//
//  ActionSheetPickerGlobalRatingDelegate.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-21.
//
//

#import <Foundation/Foundation.h>
#import "ActionSheetPicker.h"

@interface ActionSheetPickerGlobalRatingDelegate : NSObject <ActionSheetCustomPickerDelegate>

@property (assign) NSInteger selectedValue;
@property (strong) NSString *name;

- (id)initWithName:(NSString*)pickerName;

@end