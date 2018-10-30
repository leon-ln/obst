//
//  LLCandidateCase.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-08.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import "LLCaseHead.h"
#import "LLCandidate.h"
#import "LLTranslationTable.h"
#import "ActionSheetPickerStationPositionDelegate.h"
#import "LLCandidateCaseHead.h"
#import "LLSqlHandler.h"
#import "LLUtil.h"
#import "DTCoreText.h"
//#import "UIView+DTDebug.h"

@interface LLCaseHead()
{
    ActionSheetPickerStationPositionDelegate *delg;
    BOOL edited;
    LLCandidateCaseHead *cc;
    NSCache *cellCache;
}
@end

@implementation LLCaseHead

@synthesize caseId = _caseId;
@synthesize fixStation = _fixStation;
@synthesize fixPosition = _fixPosition;
@synthesize description = _description;
@synthesize index = _index;


-(int)getNumRowsForSection:(int)section
{
    return 1;
}

-(int)getNumSections
{
    return 3;
}

-(NSString*)getNameForSecion:(int)section
{
    if(section == 0)
    {
        return nil;
    }
    else if(section == 1)
    {
        return @"Settings";
    }
    else if(section == 2)
    {
        return @"Candidate answer";
    }
    else
    {
        NSLog(@"Unknown section in LLCaseHead: %i", section);
        return nil;
    }
}

-(NSString*)getCaseTitle
{
    NSString *fixStation = [[LLTranslationTable shared] stationIndexToString:[cc ansStation]];
    NSString *fixPosition = [[LLTranslationTable shared] positionIndexToString:[cc ansPosition]];
    
    return [NSString stringWithFormat:@"Case %i: %@ - %@", self.index + 1, fixStation, fixPosition];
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
	NSString *key = [NSString stringWithFormat:@"%ld-%ld", (long)indexPath.section, (long)indexPath.row];
	
	DTAttributedTextCell *cell = [cellCache objectForKey:key];
    
	if (!cell)
	{
		if (!cell)
		{
			cell = [[DTAttributedTextCell alloc] initWithReuseIdentifier:questionTextCell];
		}
        
		cell.hasFixedRowHeight = NO;
        
        [cellCache setObject:cell forKey:key];
	}
	
	[self configureCell:cell forIndexPath:indexPath];
    
    if(indexPath.section == 0 || indexPath.section == 1)
    {
        [cell setUserInteractionEnabled:NO];
    }
    else if(indexPath.section == 2)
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
    UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
    
    [ActionSheetCustomPicker showPickerWithTitle:@"Station & Position" delegate:delg showCancelButton:NO origin:cell];
    
    edited = YES;
}

- (void)tableView:(UITableView *)tableView didDeselectRowAtIndexPath:(NSIndexPath *)indexPath
{
    
}

- (CGFloat) tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    DTAttributedTextCell *cell = (DTAttributedTextCell *)[self tableView:tableView preparedCellForIndexPath:indexPath];
    
	return [cell requiredRowHeightInTableView:tableView];
}

-(NSString*)getTextForSection:(NSInteger)section index:(NSInteger)index
{
    if(section == 0)
    {
        return self.description;
    }
    else if(section == 1)
    {
        NSString *fixStation = [[LLTranslationTable shared] stationIndexToString:[self fixStation]];
        NSString *fixPosition = [[LLTranslationTable shared] positionIndexToString:[self fixPosition]];

        return [NSString stringWithFormat:@"%@ --- %@", fixStation, fixPosition];
    }
    else if(section == 2)
    {
        if(cc)
        {
            NSString *fixStation = [[LLTranslationTable shared] stationIndexToString:[cc ansStation]];
            NSString *fixPosition = [[LLTranslationTable shared] positionIndexToString:[cc ansPosition]];
            
            return [NSString stringWithFormat:@"%@ --- %@", fixStation, fixPosition];
        }
        else
        {
            return @"Select candidate answer";
        }
    }
    else
    {
        NSLog(@"Unknown section in LLCaseHead: %li", (long)section);
        return nil;
    }
}

-(void)loadWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId tableView:(UITableView*)tableView
{
    cc = [[LLSqlHandler shared] getCandidateCaseHeadWithSessionId:sessionId candidateGuid:candidateGuid opeartorId:operatorId caseHeadId:self.caseId];
    
    if(cc)
    {
        delg = [[ActionSheetPickerStationPositionDelegate alloc] initWithStation:cc.ansStation position:cc.ansPosition];
        
        [tableView selectRowAtIndexPath:[NSIndexPath indexPathForRow:0 inSection:2] animated:NO scrollPosition:0];
    }
}

-(void)saveWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId
{
    if(edited)
    {
        int64_t now = [LLUtil getCurrentTimeInMilliseconds];
                
        cc = [[LLCandidateCaseHead alloc] initWithSessionId:sessionId candidateGuid:candidateGuid operatorId:operatorId caseHeadId:self.caseId ansStation:delg.selectedStation ansPosition:delg.selectedPosition modified:now synced:0 skipped:0];
        
        [[LLSqlHandler shared] saveCandidateCaseHead:cc];
    }
}

-(void)skipped:(int)skipped sessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId
{
    cc = [[LLSqlHandler shared] getCandidateCaseHeadWithSessionId:sessionId candidateGuid:candidateGuid opeartorId:operatorId caseHeadId:self.caseId];
    
    if(cc)
    {
        int64_t now = [LLUtil getCurrentTimeInMilliseconds];
        
        cc = [[LLCandidateCaseHead alloc] initWithSessionId:sessionId candidateGuid:candidateGuid operatorId:operatorId caseHeadId:self.caseId ansStation:cc.ansStation ansPosition:cc.ansPosition modified:now synced:0 skipped:skipped];
        
        [[LLSqlHandler shared] saveCandidateCaseHead:cc];
    }
    else
    {
        NSLog(@"skippedWithSessionId case null");
    }
}

-(BOOL)hasAnswerWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId
{
    cc = [[LLSqlHandler shared] getCandidateCaseHeadWithSessionId:sessionId candidateGuid:candidateGuid opeartorId:operatorId caseHeadId:self.caseId];
    
    if(cc)
    {
        return YES;
    }
    else
    {
        return NO;
    }
}


-   (id)initWithId:(int)caseId fixStation:(int)fixStation fixPosition:(int)fixPosition description:(NSString*)description index:(int)index
{
    if((self = [super init])) 
    {
        self.caseId = caseId;
        self.fixStation = fixStation;
        self.fixPosition = fixPosition;
        self.description = description;
        
        _index = index;
        
        edited = NO;
        
        delg = [[ActionSheetPickerStationPositionDelegate alloc] initWithStation:fixStation position:fixPosition];
    }
    
    return self;
}

@end
