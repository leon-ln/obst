//
//  ActionSheetPickerMasteryRatingDelegate.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-21.
//
//

#import "ActionSheetPickerMasteryRatingDelegate.h"

@implementation ActionSheetPickerMasteryRatingDelegate
@synthesize selectedValue, name;

- (id)initWithName:(NSString*)pickerName
{
    if(self = [super init]) {
        self.selectedValue = -1;
        self.name = pickerName;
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
    
    [pickerView selectRow:(selectedValue-1) inComponent:0 animated:YES];
}

- (void)actionSheetPickerDidSucceed:(AbstractActionSheetPicker *)actionSheetPicker origin:(id)origin
{
    if([origin respondsToSelector:@selector(setHTMLString:)])
    {
        [origin performSelector:@selector(setHTMLString:) withObject:[NSString stringWithFormat:@"<span style=\"font-size:14pt;\">%@</span>", self.titleForSelectedRow]];
    }
    else if ([origin respondsToSelector:@selector(setText:)]) {
        [origin performSelector:@selector(setText:) withObject:[NSString stringWithFormat:@"%@", self.titleForSelectedRow]];
    }
}

/////////////////////////////////////////////////////////////////////////
#pragma mark - UIPickerViewDataSource Implementation
/////////////////////////////////////////////////////////////////////////

- (NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView
{
    return 1;
}

- (NSInteger)pickerView:(UIPickerView *)pickerView numberOfRowsInComponent:(NSInteger)component
{
    // Returns
    switch (component) {
        case 0: return 5;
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
        case 0: return 260.0f;
    }
    
    return 0;
}

// these methods return either a plain UIString, or a view (e.g UILabel) to display the row for the component.
// for the view versions, we cache any hidden and thus unused views and pass them back for reuse.
// If you return back a different object, the old one will be released. the view will be centered in the row rect
- (NSString *)pickerView:(UIPickerView *)pickerView titleForRow:(NSInteger)row forComponent:(NSInteger)component
{
    return [self titleForRow:row];
}

-(NSString *)titleForRow:(int)row
{
    switch (row)
    {
        case 0: return @"1. Kan assistere";
        case 1: return @"2. Kan utføre enkelte deler av prosedyren under ledet hånd";
        case 2: return @"3. Kan utføre hele prosedyren under ledet hånd";
        case 3: return @"4. Kan utføre hele prosedyren alene under supervisjon";
        case 4: return @"5. Kunne utført prosedyren alene uten supervisjon.";
    }
    return nil;
}

-(NSString*)titleForSelectedRow
{
    return [self titleForRow:selectedValue-1];
}

/////////////////////////////////////////////////////////////////////////

- (void)pickerView:(UIPickerView *)pickerView didSelectRow:(NSInteger)row inComponent:(NSInteger)component
{
    switch (component) {
        case 0:
            selectedValue = row + 1;
            return;
    }
}

@end