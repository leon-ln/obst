//
//  LLCaseProcedure.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-19.
//
//

#import "LLCaseProcedure.h"
#import "ActionSheetPickerCustomDelegate.h"
#import "LLCandidateCaseProcedure.h"
#import "LLSqlHandler.h"
#import "LLUtil.h"
#import "DTCoreText.h"
//#import "UIView+DTDebug.h"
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

@synthesize caseId = _caseId, description = _description, options = _options, index = _index, globalRatingId = _globalRatingId;

-(int)getNumRowsForSection:(int)section
{
    if(section == 0)
    {
        return 1;
    }
    else if(section == 1)
    {
        return (int)[self.options count];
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
    int numOption = (int)[self.options count];
    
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
	NSString *key = [NSString stringWithFormat:@"%ld-%ld", (long)indexPath.section, (long)indexPath.row];
	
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
        
        ActionSheetPickerCustomDelegate *delg = [delgs objectAtIndex:indexPath.row];
        
        if(delg.selectedValue <= 0)
        {
            delg.selectedValue = 3;
        }
        
        [ActionSheetCustomPicker showPickerWithTitle:delg.name delegate:delg showCancelButton:NO origin:cell initialSelections:[NSArray arrayWithObject:@(delg.selectedValue-1)]];
    }
    if (indexPath.section == 3)
    {
        UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
        
        ActionSheetPickerCustomDelegate *delg = [delgs objectAtIndex:5];
        
        if(delg.selectedValue <= 0)
        {
            delg.selectedValue = 1;
        }
        
        [ActionSheetCustomPicker showPickerWithTitle:delg.name delegate:delg showCancelButton:NO origin:cell initialSelections:[NSArray arrayWithObject:@(delg.selectedValue-1)]];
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
            
            if(delg.selectedValue <= 0)
            {
                delg.selectedValue = 1;
            }
            
            [ActionSheetCustomPicker showPickerWithTitle:delg.name delegate:delg showCancelButton:NO origin:cell initialSelections:[NSArray arrayWithObject:@(delg.selectedValue-1)]];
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
            
            return [delg fullText];
        }
    }
    else if(section == 2)
    {
        ActionSheetPickerCustomDelegate *delg = [delgs objectAtIndex:index];

        return [delg fullText];
    }
    else if(section == 3)
    {
        ActionSheetPickerCustomDelegate *delg = [delgs objectAtIndex:5];
        
        return [delg fullText];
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
        ActionSheetPickerCustomDelegate *grd = [delgs objectAtIndex:i];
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
        ActionSheetPickerCustomDelegate *grd = [delgs objectAtIndex:5];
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
        ActionSheetPickerCustomDelegate *delg = [delgs objectAtIndex:i];
        
        int ga = [delg selectedValue];
        
        [globans addObject:[NSNumber numberWithInt:ga]];
    }
    
    /* Save rating */
    ActionSheetPickerCustomDelegate *delg = [delgs objectAtIndex:5];
    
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

-(id)initWithId:(int)caseId description:(NSString *)description options:(NSArray *)options index:(int)index globalRatingId:(int)globalRatingId
{
    if((self = [super init]))
    {
        _caseId = caseId;
        _description = description;
        _options = options;
        _globalRatingId = globalRatingId;
        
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
        
        NSArray *mastery = [NSArray arrayWithObjects:@"1. Kan assistere.",@"2. Kan utføre enkelte deler av prosedyren under ledet hånd.",@"3. Kan utføre hele prosedyren under ledet hånd.",@"4. Kan utføre hele prosedyren alene under supervisjon.",@"5. Kunne utført prosedyren alene uten supervisjon.", nil];
        
        if (globalRatingId == 0)
        {
            NSArray *economy = [NSArray arrayWithObjects:@"1. Mange unødvendige/klumsete bevegelser.",@"2. Overveiende unødvendige/klumsete bevegelser, men tidvis sikker.",@"3. Effektive bevegelser, men enkelte unødvendige/klumsete bevegelser.",@"4. Nesten maksimal bevegelsesøkonomi, men et par klumsete bevegelser.",@"5. Maksimal bevegelssøkonomi og ingen klumsethet.", nil];
            NSArray *secure = [NSArray arrayWithObjects:@"1. Virket stresset/usikker hele tiden.",@"2. Overveiende stresset/usikker, men tidvis mer sikker.",@"3. Virker å ha kontroll, men tidvis litt stresset/usikker.",@"4. Utstråler ro og kontroll mesteparten av tiden, men glimt av minimalt stress/usikkerhet.",@"5. Utstråler ro og kontroll hele tiden.", nil];
            NSArray *respect = [NSArray arrayWithObjects:@"1. Ofte unødvendig makt eller risiko for skade grunnet inadekvat utførelse av grep.",@"2. Ganske ofte unødvendig makt eller risiko for skade, men tidvis forsiktig håndtering av vevet.",@"3. Forsiktig håndtering av vevet, men tidvis risiko for (minimal) skade (feil du må rette opp der og da).",@"4. Overveiende forsiktig håndtering av vevet, kun 1-2 ganger risiko for (minimal) skade (feil man kunne gjennomgått etterpå).",@"5. Konsistent og korrekt teknikk uten økt risiko for skade.", nil];
            NSArray *flow = [NSArray arrayWithObjects:@"1. Upresis, gal utførelse i tilnærmingen til intervensjonen. Trengte instruksjon på mesteparten av stegene.",@"2. Overveiende upresis, gal utførelse, men klarte enkelte deler av prosedyren selv.",@"3.  Grundig utførelse med enkelte feil/stopp.",@"4. Overveiende grundig og korrekt teknikk, men enkelte tilfeller av kortvarig nøling (henter seg inn selv).",@"5. Flytende, trygg og korrekt teknikk i alle stadier av prosedyren. Demonstrerte kjennskap til alle steg i prosedyren.", nil];
            NSArray *communication = [NSArray arrayWithObjects:@"1. Svært dårlig eller ingen kommunikasjon med paret eller assistenter.",@"2. Bristende kommunikasjon med paret eller assistenter, kun enkelte steder adekvat.",@"3. Ga god informasjon, men enkelte mangler i kommunikasjonen enten til paret eller assistenter.",@"4. Overveiende god kommunikasjon med både par og assistenter, kun tidvise (minimale) mangler.",@"5. God, tydelig og adekvat kommunikasjon med både paret og assistenter gjennom hele prosedyren.", nil];
            
            delgs = [NSArray arrayWithObjects:[[ActionSheetPickerCustomDelegate alloc] initWithName:@"Økonomi/selvsikkerhet i bevegelser" options:economy],[[ActionSheetPickerCustomDelegate alloc] initWithName:@"Selvsikkerhet/ro" options:secure],[[ActionSheetPickerCustomDelegate alloc] initWithName:@"Respekt for vev (mor og/eller barn)" options:respect],[[ActionSheetPickerCustomDelegate alloc] initWithName:@"Flyt av utførelse" options:flow],[[ActionSheetPickerCustomDelegate alloc] initWithName:@"Kommunikasjon" options:communication],[[ActionSheetPickerCustomDelegate alloc] initWithName:@"Mestringsnivå" options:mastery], nil];

        }
        else
        {
            NSArray *economy = [NSArray arrayWithObjects:@"1. Mange unødvendige bevegelser.",@"2.",@"3. Effektive bevegelser, men enkelte unødvendige bevegelser.",@"4.",@"5. Maksimal bevegelssøkonomi.", nil];
            NSArray *secure = [NSArray arrayWithObjects:@"1. Gjentatte tentative eller klumsete bevegelser med instrumentene.",@"2.",@"3.  Kompetent bruk av instrumentene, men fremstår tidvis litt stiv og klumsete.",@"4.",@"5.  Flytende bevegelser med instrumentene og ingen klumsethet.", nil];
            NSArray *time = [NSArray arrayWithObjects:@"1. Bruker for lang tid på å utføre tilfredstillende.",@"2.",@"3. Intermediær bruk av tid for å utføre tilfredsstillende.",@"4.",@"5. Minimal bruk av tid for å utføre tilfredsstillende.", nil];
            NSArray *error = [NSArray arrayWithObjects:@"1. Ofte unødvendig makt eller risiko for skade grunnet inadekvat bruk av instrumentene.",@"2.",@"3. Forsiktig håndtering av vevet, men tidvis risiko for (minimal) skade.",@"4.",@"5. Konsistent og korrekt håndtering av vevet uten økt risiko for skade.", nil];
            NSArray *flow = [NSArray arrayWithObjects:@"1. Upresis, gal teknikk i tilnærmingen til den operative intervensjonen.",@"2.",@"3. Grundig teknikk med enkelte feil.",@"4.",@"5. Flytende, trygg og korrekt teknikk i alle stadier av den operative prosedyren.", nil];
            
            delgs = [NSArray arrayWithObjects:[[ActionSheetPickerCustomDelegate alloc] initWithName:@"Økonomi i bevegelser" options:economy],[[ActionSheetPickerCustomDelegate alloc] initWithName:@"Selvsikkerhet i bevegelser/instrumenthåndtering" options:secure],[[ActionSheetPickerCustomDelegate alloc] initWithName:@"Tidsbruk" options:time],[[ActionSheetPickerCustomDelegate alloc] initWithName:@"Feil: Respekt for vev (perineum, vulva og vaginal)" options:error],[[ActionSheetPickerCustomDelegate alloc] initWithName:@"Flyt av teknikk" options:flow],[[ActionSheetPickerCustomDelegate alloc] initWithName:@"Mestringsnivå" options:mastery], nil];
        }
        
        cc = [[LLCandidateCaseProcedure alloc] initWithOptionsSize:[self.options count]];
        
    }
    
    return self;
}

@end
