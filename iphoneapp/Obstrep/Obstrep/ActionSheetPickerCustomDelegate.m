//
//  ActionSheetPickerCustomDelegate.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-21.
//
//

#import "ActionSheetPickerCustomDelegate.h"
#import "DTCoreText.h"

@implementation ActionSheetPickerCustomDelegate
@synthesize selectedValue, name, options = _options;

- (id)initWithName:(NSString*)pickerName options:(NSArray*)pickerOptions
{
    if(self = [super init]) {
        self.selectedValue = -1;
        self.name = pickerName;
        _options = pickerOptions;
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
    DTAttributedTextCell *cell = (DTAttributedTextCell*)origin;
    
    [cell setHTMLString:[self fullText]];
    
    id view = [cell superview];
    
    while (view && [view isKindOfClass:[UITableView class]] == NO) {
        view = [view superview];
    }
    
    UITableView *tableView = (UITableView *)view;
    
    [cell setNeedsLayout];
    [tableView reloadData];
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
    switch (component) {
        case 0: return [self.options count];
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
    return [self.options objectAtIndex:row];
}

-(NSString*)titleForSelectedRow
{
    return [self titleForRow:selectedValue-1];
}

-(NSString*)fullText
{
    if(selectedValue > 0)
    {
        return [NSString stringWithFormat:@"<span style=\"font-size:14pt;\"><b>%@:</b><br>%@</span>", self.name, self.titleForSelectedRow];
    }
    else
    {
        return [NSString stringWithFormat:@"<span style=\"font-size:14pt;\"><b>%@</b></span>", self.name];
    }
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