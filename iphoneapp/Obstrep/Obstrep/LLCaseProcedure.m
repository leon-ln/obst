//
//  LLCaseProcedure.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-19.
//
//

#import "LLCaseProcedure.h"
#import "ActionSheetPickerGlobalRatingDelegate.h"
#import "ActionSheetPickerMasteryRatingDelegate.h"
#import "ActionSheetPickerCustomDelegate.h"
#import "LLCandidateCaseProcedure.h"
#import "LLSqlHandler.h"
#import "LLUtil.h"
#import "DTCoreText.h"
#import "UIView+DTDebug.h"
#import "LLDbCaseProcedureOption.h"
#import "LLCaseProcedureOption.h"

@interface LLCaseProcedure()
{
    NSArray *delgs;
    BOOL edited;
    LLCandidateCaseProcedure *cc;
    NSCache *cellCache;
}

@end

@implementation LLCaseProcedure

@synthesize caseId = _caseId, description = _description, options = _options, index = _index;

-(int)getNumRowsForSection:(int)section
{
    if(section == 0)
    {
        return 1;
    }
    else if(section == 1)
    {
        return [self.options count];
    }
    else if(section == 2)
    {
        return 5;
    }
    else if(section == 3)
    {
        return 1;
    }
    else
    {
        NSLog(@"Unknown section in LLCaseProcedure: %i", section);
        return 0;
    }
}

-(int)getNumSections
{
    return 4;
}

-(NSString*)getNameForSecion:(int)section
{
    if(section == 0)
    {
        return nil;
    }
    else if(section == 1)
    {
        return @"Checklist";
    }
    else if(section == 2)
    {
        return @"Global rating";
    }
    else if(section == 3)
    {
        return @"Mastery";
    }
    else
    {
        NSLog(@"Unknown section in LLCaseProcedure: %i", section);
        return nil;
    }
}

-(NSString*)getCaseTitle
{
    int totGlobal = cc.getTotalGlobal;
    int totOption = cc.getTotalOptions;
    int numOption = [self.options count];
    
    return [NSString stringWithFormat:@"Case %i: %i/%i - %i", self.index+1, totOption, numOption, totGlobal];
}

-(bool)isHtml:(NSString*)text
{
    return [text rangeOfString:@"<p"].location != NSNotFound || [text rangeOfString:@"<br>"].location != NSNotFound || [text rangeOfString:@"<span"].location != NSNotFound || [text rangeOfString:@"<div"].location != NSNotFound;
}

- (void)configureCell:(DTAttributedTextCell *)cell forIndexPath:(NSIndexPath *)indexPath
{
	NSString *html;
    
    NSString *text = [self getTextForSection:indexPath.section index:indexPath.row];
    
    if(![self isHtml:text])
    {
        // For non html questions we have to translate newline to brs.
        text = [text stringByReplacingOccurrencesOfString:@"\n" withString:@"<br>\n"];
    }

    html = [NSString stringWithFormat:@"<span style=\"font-size:14pt;\">%@</span>", text];
    
	[cell setHTMLString:html];
	
	cell.attributedTextContextView.shouldDrawImages = YES;
}

- (DTAttributedTextCell *)tableView:(UITableView *)tableView preparedCellForIndexPath:(NSIndexPath *)indexPath
{
    static NSString *questionTextCell = @"questionText";
    
	// workaround for iOS 5 bug
	NSString *key = [NSString stringWithFormat:@"%d-%d", indexPath.section, indexPath.row];
	
	DTAttributedTextCell *cell = [cellCache objectForKey:key];
    
	if (!cell)
	{
        cell = [[DTAttributedTextCell alloc] initWithReuseIdentifier:questionTextCell];
		
		cell.hasFixedRowHeight = NO;
        
        [cellCache setObject:cell forKey:key];
	}
	
	[self configureCell:cell forIndexPath:indexPath];
    
    if(indexPath.section == 0)
    {
        [cell setUserInteractionEnabled:NO];
    }
    else if(indexPath.section == 1 || indexPath.section == 2 || indexPath.section == 3)
    {
        [cell setUserInteractionEnabled:YES];
    }
	
	return cell;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    DTAttributedTextCell *cell = (DTAttributedTextCell *)[self tableView:tableView preparedCellForIndexPath:indexPath];
	
	return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (indexPath.section == 2)
    {
        UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
        
        ActionSheetPickerGlobalRatingDelegate *delg = [delgs objectAtIndex:indexPath.row];
        
        if(delg.selectedValue < 0)
        {
            delg.selectedValue = 3;
        }
        
        [ActionSheetCustomPicker showPickerWithTitle:delg.name delegate:delg showCancelButton:NO origin:cell];
    }
    if (indexPath.section == 3)
    {
        UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
        
        ActionSheetPickerMasteryRatingDelegate *delg = [delgs objectAtIndex:5];
        
        if(delg.selectedValue < 0)
        {
            delg.selectedValue = 0;
        }
        
        [ActionSheetCustomPicker showPickerWithTitle:delg.name delegate:delg showCancelButton:NO origin:cell];
    }
    else if(indexPath.section == 1)
    {
        LLCaseProcedureOption *opt = [self.options objectAtIndex:indexPath.row];
        
        if([opt isSimple])
        {
            [cc setRowSelectedWithIndex:indexPath.row];
        }
        else
        {
            UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
            ActionSheetPickerCustomDelegate *delg = [opt actionPicker];
            
            if(delg.selectedValue < 0)
            {
                delg.selectedValue = 0;
            }
            
            [ActionSheetCustomPicker showPickerWithTitle:delg.name delegate:delg showCancelButton:NO origin:cell];
        }
    }
}

- (void)tableView:(UITableView *)tableView didDeselectRowAtIndexPath:(NSIndexPath *)indexPath
{
    if(indexPath.section == 1)
    {
        LLCaseProcedureOption *opt = [self.options objectAtIndex:indexPath.row];
        
        if([opt isSimple])
        {
            [cc setRowDeselectedWithIndex:indexPath.row];
        }
    }
}

- (CGFloat) tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    DTAttributedTextCell *cell = (DTAttributedTextCell *)[self tableView:tableView preparedCellForIndexPath:indexPath];
    
	return [cell requiredRowHeightInTableView:tableView];
}

-(NSString*)getTextForSection:(int)section index:(int)index
{
    if(section == 0)
    {
        return self.description;
    }
    else if(section == 1)
    {
        LLCaseProcedureOption *opt = [self.options objectAtIndex:index];
        
        if([opt isSimple])
        {
            return [opt text];
        }
        else
        {
            ActionSheetPickerCustomDelegate *delg = [opt actionPicker];
            
            if(delg.selectedValue > 0)
            {
                return [delg titleForSelectedRow];
            }
            
            return delg.name;
        }
    }
    else if(section == 2)
    {
        ActionSheetPickerGlobalRatingDelegate *delg = [delgs objectAtIndex:index];
        
        int selectedVal = [delg selectedValue];
        
        if(selectedVal > 0)
        {
            return [NSString stringWithFormat:@"%@: %i",delg.name,selectedVal];
        }
        
        return delg.name;
    }
    else if(section == 3)
    {
        ActionSheetPickerMasteryRatingDelegate *delg = [delgs objectAtIndex:5];
        
        int selectedVal = [delg selectedValue];
        
        if(selectedVal > 0)
        {
            return [delg titleForSelectedRow];
        }
        
        return delg.name;
    }
    else
    {
        NSLog(@"Unknown section in LLCaseProcedure: %i", section);
        return nil;
    }
}

-(void)loadWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId tableView:(UITableView*)tableView
{
    cc = [[LLSqlHandler shared] getCandidateCaseProcedureWithSessionId:sessionId candidateGuid:candidateGuid opeartorId:operatorId caseProcedureId:self.caseId];
    
    if(!cc)
    {
        cc = [[LLCandidateCaseProcedure alloc] initWithOptionsSize:[self.options count]];
    }
    
    /* Support old global rating that had 5, now has 6 with mastery tacked on */
    if([cc.options count] != [self.options count] || ([cc.globalRating count] != 6 && [cc.globalRating count] != 5))
    {
        NSLog(@"Old options/global rating does not match new. Resetting");
        cc = [[LLCandidateCaseProcedure alloc] initWithOptionsSize:[self.options count]];
    }
    
    // Set global rating
    assert(([cc.globalRating count] == 5 || [cc.globalRating count] == 6));
        
    for (int i = 0; i < 5; i++)
    {
        ActionSheetPickerGlobalRatingDelegate *grd = [delgs objectAtIndex:i];
        NSNumber *ans = [cc.globalRating objectAtIndex:i];
        
        if(ans.integerValue > 0)
        {
            grd.selectedValue = ans.integerValue;
            
            [tableView selectRowAtIndexPath:[NSIndexPath indexPathForRow:i inSection:2] animated:NO scrollPosition:0];
        }
        else
        {
            grd.selectedValue = -1;
        }
    }
    
    if([cc.globalRating count] == 6)
    {
        ActionSheetPickerMasteryRatingDelegate *grd = [delgs objectAtIndex:5];
        NSNumber *ans = [cc.globalRating objectAtIndex:5];
        
        if(ans.integerValue > 0)
        {
            grd.selectedValue = ans.integerValue;
            
            [tableView selectRowAtIndexPath:[NSIndexPath indexPathForRow:0 inSection:3] animated:NO scrollPosition:0];
        }
        else
        {
            grd.selectedValue = -1;
        }
    }
        
    // Set selected options
    for (int i = 0; i < [self.options count]; i++)
    {
        LLCaseProcedureOption *opt = [self.options objectAtIndex:i];
        NSNumber *ans = [cc.options objectAtIndex:i];
        
        if(![opt isSimple])
        {
            ActionSheetPickerCustomDelegate *delg = [opt actionPicker];
            
            delg.selectedValue = ans.integerValue;
            
            if(ans.integerValue <= 0)
            {
                delg.selectedValue = -1;
            }
        }
        
        if(ans.integerValue > 0)
        {
            [tableView selectRowAtIndexPath:[NSIndexPath indexPathForRow:i inSection:1] animated:NO scrollPosition:0];
        }
    }
}

-(void)saveWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId
{    
    NSMutableArray *globans = [[NSMutableArray alloc] initWithCapacity:6];
    
    /* Save global rating */
    for (int i = 0; i < 5; i++)
    {
        ActionSheetPickerGlobalRatingDelegate *delg = [delgs objectAtIndex:i];
        
        int ga = [delg selectedValue];
        
        [globans addObject:[NSNumber numberWithInt:ga]];
    }
    
    /* Save rating */
    ActionSheetPickerMasteryRatingDelegate *delg = [delgs objectAtIndex:5];
    
    int ga = [delg selectedValue];
    
    [globans addObject:[NSNumber numberWithInt:ga]];
    
    cc.globalRating = globans;
    
    /* Save new option values */
    for(int i = 0; i < _options.count; i++)
    {
        LLCaseProcedureOption *opt = [_options objectAtIndex:i];
        
        if(![opt isSimple])
        {
            int answer = [opt.actionPicker selectedValue];
            
            [cc setRowAnswerWithIndex:i answer:answer];
        }
    }
    
    [cc saveWithSessionId:sessionId candidateGuid:candidateGuid opeartorId:operatorId caseProcedureId:self.caseId];
}

-(void)skipped:(int)skipped sessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId
{
    [cc skipped:skipped sessionId:sessionId candidateGuid:candidateGuid opeartorId:operatorId caseProcedureId:self.caseId];
}

-(BOOL)hasAnswerWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId
{
    cc = [[LLSqlHandler shared] getCandidateCaseProcedureWithSessionId:sessionId candidateGuid:candidateGuid opeartorId:operatorId caseProcedureId:self.caseId];
    
    if(cc)
    {
        return YES;
    }
    else
    {
        return NO;
    }
}

-(id)initWithId:(int)caseId description:(NSString *)description options:(NSArray *)options index:(int)index
{
    if((self = [super init]))
    {
        _caseId = caseId;
        _description = description;
        _options = options;
        
        NSMutableArray *tmpOptions = [NSMutableArray array];
        NSMutableDictionary *dict = [NSMutableDictionary dictionary];
        
        for(LLDbCaseProcedureOption *opt in options)
        {
            id foundArray = [dict objectForKey: @(opt.optionId)];
            
            if ( nil == foundArray )
            {
                foundArray = [NSMutableArray array];
                [dict setObject: foundArray forKey: @(opt.optionId)];
            }
            
            [foundArray addObject: opt];
        }
        
        for(NSNumber *num in dict)
        {
            NSArray *subOpts = [dict objectForKey:num];
            
            [tmpOptions addObject:[[LLCaseProcedureOption alloc] initWithId:[num integerValue] options:subOpts]];
        }
        
        _options = [tmpOptions sortedArrayUsingSelector:@selector(compare:)];
        
        NSLog(@"Options: %@", _options);
        
        _index = index;
        
        delgs = [NSArray arrayWithObjects:[[ActionSheetPickerGlobalRatingDelegate alloc] initWithName:@"1. Kunnskap om prosedyren"],[[ActionSheetPickerGlobalRatingDelegate alloc] initWithName:@"2. Flyt"],[[ActionSheetPickerGlobalRatingDelegate alloc] initWithName:@"3. Kommunikasjon"],[[ActionSheetPickerGlobalRatingDelegate alloc] initWithName:@"4. Selvtillit/ro "],[[ActionSheetPickerGlobalRatingDelegate alloc] initWithName:@"5. Teknisk ferdighet"],[[ActionSheetPickerMasteryRatingDelegate alloc] initWithName:@"Mestringsnivå"], nil];
        
        cc = [[LLCandidateCaseProcedure alloc] initWithOptionsSize:[self.options count]];
        
    }
    
    return self;
}

@end
