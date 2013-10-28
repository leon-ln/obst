//
//  ActionSheetPickerMasteryRatingDelegate.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-21.
//
//

#import <Foundation/Foundation.h>
#import "ActionSheetPicker.h"

@interface ActionSheetPickerMasteryRatingDelegate : NSObject <ActionSheetCustomPickerDelegate>

@property (assign) int selectedValue;
@property (strong) NSString *name;

- (id)initWithName:(NSString*)pickerName;
- (NSString *)titleForRow:(int)row;
- (NSString*)titleForSelectedRow;

@end