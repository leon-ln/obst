//
//  ActionSheetPickerCustomDelegate.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-21.
//
//

#import <Foundation/Foundation.h>
#import "ActionSheetPicker.h"

@interface ActionSheetPickerCustomDelegate : NSObject <ActionSheetCustomPickerDelegate>

@property (assign) int selectedValue;
@property (strong) NSString *name;
@property (strong,readonly) NSArray *options;

- (id)initWithName:(NSString*)pickerName options:(NSArray*)pickerOptions;
- (NSString *)titleForRow:(int)row;
- (NSString*)titleForSelectedRow;
- (NSString*)fullText;

@end