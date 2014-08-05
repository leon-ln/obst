//
//  LLCaseProcedureOption.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2014-04-18.
//
//

#import <Foundation/Foundation.h>
#import "ActionSheetPickerCustomDelegate.h"

@interface LLCaseProcedureOption : NSObject

@property (assign,readonly) int optionId;
@property (strong,readonly) NSString *text;
@property (strong,readonly) NSArray *subOptions;
@property (strong,readonly) ActionSheetPickerCustomDelegate *actionPicker;

- (BOOL)isSimple;

- (NSComparisonResult)compare:(LLCaseProcedureOption *)otherObject;

- (NSString *)description;

- (id)initWithId:(int)optionId options:(NSArray*)options;

@end
