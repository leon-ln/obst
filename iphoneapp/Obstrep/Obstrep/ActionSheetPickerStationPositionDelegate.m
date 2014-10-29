//
//  ActionSheetPickerCustomPickerDelegate.m
//  ActionSheetPicker
//
//  Created by  on 13/03/2012.
//  Copyright (c) 2012 Club 15CC. All rights reserved.
//

#import "ActionSheetPickerStationPositionDelegate.h"
#import "LLTranslationTable.h"

@implementation ActionSheetPickerStationPositionDelegate

@synthesize selectedStation, selectedPosition, strSelectedStation, strSelectedPosition;

- (id)init 
{
    return [self initWithStation:0 position:0];
}

- (id)initWithStation:(NSInteger)station position:(NSInteger)position
{
    if(self = [super init]) {
        stations = [[LLTranslationTable shared] stations];
        positions = [[LLTranslationTable shared] positions];
        
        self.selectedStation = station;
        self.selectedPosition = position;
        self.strSelectedStation = [stations objectAtIndex:station];
        self.strSelectedPosition = [positions objectAtIndex:position];
    }
    
    return self;
}

/////////////////////////////////////////////////////////////////////////
#pragma mark - ActionSheetCustomPickerDelegate Optional's 
/////////////////////////////////////////////////////////////////////////
- (void)configurePickerView:(UIPickerView *)pickerView
{
    // Override default and hide selection indicator
    pickerView.showsSelectionIndicator = YES;
    
    [pickerView selectRow:selectedStation inComponent:0 animated:YES];
    [pickerView selectRow:selectedPosition inComponent:1 animated:YES];

}

- (void)actionSheetPickerDidSucceed:(AbstractActionSheetPicker *)actionSheetPicker origin:(id)origin
{    
    if([origin respondsToSelector:@selector(setHTMLString:)])
    {
        [origin performSelector:@selector(setHTMLString:) withObject:[NSString stringWithFormat:@"<span style=\"font-size:14pt;\">%@ --- %@</span>", strSelectedStation, strSelectedPosition]];
    }
    else if ([origin respondsToSelector:@selector(setText:)]) {
        [origin performSelector:@selector(setText:) withObject:[NSString stringWithFormat:@"%@ --- %@", strSelectedStation, strSelectedPosition]];
    }
}

/////////////////////////////////////////////////////////////////////////
#pragma mark - UIPickerViewDataSource Implementation
/////////////////////////////////////////////////////////////////////////

- (NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView 
{ 
    return 2; 
}

- (NSInteger)pickerView:(UIPickerView *)pickerView numberOfRowsInComponent:(NSInteger)component
{ 
    // Returns
    switch (component) {
        case 0: return [stations count];
        case 1: return [positions count];
    }
    return 0;
}

/////////////////////////////////////////////////////////////////////////
#pragma mark UIPickerViewDelegate Implementation
/////////////////////////////////////////////////////////////////////////

// returns width of column and height of row for each component. 
- (CGFloat)pickerView:(UIPickerView *)pickerView widthForComponent:(NSInteger)component
{
    switch (component) {
        case 0: return 60.0f;
        case 1: return 260.0f;
    }
    
    return 0;
}
/*- (CGFloat)pickerView:(UIPickerView *)pickerView rowHeightForComponent:(NSInteger)component 
 {
 return 
 }
 */
// these methods return either a plain UIString, or a view (e.g UILabel) to display the row for the component.
// for the view versions, we cache any hidden and thus unused views and pass them back for reuse. 
// If you return back a different object, the old one will be released. the view will be centered in the row rect  
- (NSString *)pickerView:(UIPickerView *)pickerView titleForRow:(NSInteger)row forComponent:(NSInteger)component
{
    switch (component) {
        case 0: return [stations objectAtIndex:row];
        case 1: return [positions objectAtIndex:row];
    }
    return nil;
}

/////////////////////////////////////////////////////////////////////////

- (void)pickerView:(UIPickerView *)pickerView didSelectRow:(NSInteger)row inComponent:(NSInteger)component
{
    switch (component) {
        case 0:
            selectedStation = row;
            strSelectedStation = [stations objectAtIndex:row];
            return;
            
        case 1:
            selectedPosition = row;
            strSelectedPosition = [positions objectAtIndex:row];
            return;
    }
}

@end
