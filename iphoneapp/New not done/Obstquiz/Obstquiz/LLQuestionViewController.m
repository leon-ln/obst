//
//  LLQuestionViewController.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-10.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <QuartzCore/QuartzCore.h>
#import <MediaPlayer/MediaPlayer.h>

#import "LLQuestionViewController.h"

#import "LLQuestionAnswerViewController.h"
#import "LLLocalNotificationHandler.h"
#import "LLQuestion.h"
#import "LLQuiz.h"
#import "LLQuizHandler.h"
#import "LLUtil.h"
#import "DTCoreText.h"
#import "UIView+DTDebug.h"

@implementation LLQuestionViewController

@synthesize question = _question;
@synthesize mediaPlayers;

- (NSMutableSet *)mediaPlayers
{
	if (!mediaPlayers)
	{
		mediaPlayers = [[NSMutableSet alloc] init];
	}
	
	return mediaPlayers;
}



-(void)updateView
{
    [self addData];
}

-(void)addData
{
    [self.tableView reloadData];
}

- (void)awakeFromNib
{
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
        self.clearsSelectionOnViewWillAppear = NO;
        self.contentSizeForViewInPopover = CGSizeMake(320.0, 600.0);
    }
    [super awakeFromNib];
}

- (void)viewDidLoad
{
    [super viewDidLoad];

    self.title = [NSString stringWithFormat:@"Question %i",self.question.index+1];

    // establish a cache for prepared cells because heightForRow... and cellForRow... both need the same cell for an index path
    cellCache = [[NSCache alloc] init];

    // on iOS 6 we can register the attributed cells for the identifier
    #if __IPHONE_OS_VERSION_MIN_REQUIRED >= 60000
        [self.tableView registerClass:[DTAttributedTextCell class] forCellReuseIdentifier:AttributedTextCellReuseIdentifier];
    #endif
}

-(void)viewWillAppear:(BOOL)animated
{
    self.tableView.allowsSelection = [self.question canEdit];
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

#pragma mark - Table View

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return self.question.getQuestionRows;
}

- (void)configureCell:(DTAttributedTextCell *)cell forIndexPath:(NSIndexPath *)indexPath
{
	NSString *html;
    
    if(indexPath.row == 0)
    {
        NSString *title = [self.question getTextForRowIndex:indexPath.row];
        
        
        if(![self.question html])
        {
            // For non html questions we have to translate newline to brs.
            title = [title stringByReplacingOccurrencesOfString:@"\n" withString:@"<br>\n"];
        }
        
        
//        html = [NSString stringWithFormat:@"<img src=\"data:image/gif;base64,R0lGODlhDwAPAKECAAAAzMzM/////wAAACwAAAAADwAPAAACIISPeQHsrZ5ModrLlN48CXF8m2iQ3YmmKqVlRtW4MLwWACH+H09wdGltaXplZCBieSBVbGVhZCBTbWFydFNhdmVyIQAAOw==\" alt=\"Base64 encoded image\" width=\"100\" height=\"100\"/><span style=\"font-size:14pt;\">%@</span>", title];
        
        html = [NSString stringWithFormat:@"<span style=\"font-size:14pt;\">%@</span>", title];
//        html = [NSString stringWithFormat:@"<img src=\"https://si0.twimg.com/profile_images/1401231905/Cocoanetics_Square_reasonably_small.jpg\" alt=\"Base64 encoded image\" width=\"100\" height=\"100\"/><span style=\"font-size:14pt;\">%@</span>", title];

    }
    else
    {
        NSString *title = [self.question getOptionForRowIndex:indexPath.row];
        NSString *description = [self.question getTextForRowIndex:indexPath.row];
        
        html = [NSString stringWithFormat:@"<span style=\"font-size:14pt;\"><b>%@.&nbsp;</b><span style=\"color:darkblue;\">%@</span></span>", title, description];
    }

	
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
		if (!cell)
		{
			cell = [[DTAttributedTextCell alloc] initWithReuseIdentifier:questionTextCell];
		}
        
		cell.hasFixedRowHeight = NO;
        
        [cellCache setObject:cell forKey:key];
	}
	
	[self configureCell:cell forIndexPath:indexPath];
    
    // Make sure that the cell has the correct marking, oterwise it's lost as we scroll
    if([[tableView indexPathsForSelectedRows] containsObject:indexPath])
    {
        cell.accessoryType = UITableViewCellAccessoryCheckmark;
    }
    else
    {
        cell.accessoryType = UITableViewCellAccessoryNone;
    }
	
	return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
	DTAttributedTextCell *cell = (DTAttributedTextCell *)[self tableView:tableView preparedCellForIndexPath:indexPath];
    
	return [cell requiredRowHeightInTableView:tableView];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
	DTAttributedTextCell *cell = (DTAttributedTextCell *)[self tableView:tableView preparedCellForIndexPath:indexPath];
	
	return cell;
}

//- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
//{
//    static NSString *questionTextCell = @"questionText";
//    static NSString *questionOptionCell = @"questionOption";
//    UITableViewCell *cell;
//    
//    if(indexPath.row == 0)
//    {
//        cell = [tableView dequeueReusableCellWithIdentifier:questionTextCell];
//        
//        if (cell == nil)
//        {
//            cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:questionTextCell];
//        }
//        
//        cell.textLabel.text = [self.question getTextForRowIndex:indexPath.row];
//        cell.textLabel.lineBreakMode = UILineBreakModeWordWrap;
//        cell.textLabel.numberOfLines = 0;
//        cell.textLabel.font = [UIFont fontWithName:@"Helvetica" size:17.0];
//    }
//    else
//    {
//        cell = [tableView dequeueReusableCellWithIdentifier:questionOptionCell];
//        
//        if (cell == nil)
//        {
//            cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:questionOptionCell];
//        }
//        
//        cell.textLabel.text = [self.question getOptionForRowIndex:indexPath.row];
//        cell.detailTextLabel.text = [self.question getTextForRowIndex:indexPath.row];
//        //cell.detailTextLabel.textAlignment = UITextAlignmentLeft;
//        cell.detailTextLabel.lineBreakMode = UILineBreakModeWordWrap;
//        cell.detailTextLabel.numberOfLines = 0;
//        cell.detailTextLabel.font = [UIFont fontWithName:@"Helvetica" size:17.0];
//    }
//    
//    // Make sure that the cell has the correct marking, oterwise it's lost as we scroll
//    if([[tableView indexPathsForSelectedRows] containsObject:indexPath])
//    {
//        cell.accessoryType = UITableViewCellAccessoryCheckmark;
//    }
//    else
//    {
//        cell.accessoryType = UITableViewCellAccessoryNone;
//    }
//
//    return cell;
//}

//- (CGFloat) tableView:(UITableView *)aTableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
//{
//    NSString *cellText = [self.question getTextForRowIndex:indexPath.row];
//
//    UIFont *cellFont = [UIFont fontWithName:@"Helvetica" size:17.0];
////    CGSize constraintSize = CGSizeMake(280.0f, MAXFLOAT);
////    CGSize labelSize = [cellText sizeWithFont:cellFont constrainedToSize:constraintSize lineBreakMode:UILineBreakModeWordWrap];
////
////    return labelSize.height + 20;
//    return [LLUtil heightForRowWithText:cellText font:cellFont];
//}

- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    return NO;
}

- (NSIndexPath *)tableView:(UITableView *)tv willSelectRowAtIndexPath:(NSIndexPath *)path
{
    // Prevent the first row from beeing selected
    if ([path indexAtPosition:1] != 0)
    {
        return path;
    }
    
    return nil;
}

- (void)tableView:(UITableView *)tableView didDeselectRowAtIndexPath:(NSIndexPath *)indexPath
{
    UITableViewCell *cur = [tableView cellForRowAtIndexPath:indexPath];
    
    cur.accessoryType = UITableViewCellAccessoryNone;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
    
    cell.accessoryType = UITableViewCellAccessoryCheckmark;
}

- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    if ([[segue identifier] isEqualToString:@"questionAnswer"])
    {
        /* Get the user's answers */
        NSArray *indices = [self.tableView indexPathsForSelectedRows];
        
        NSMutableArray *userAnswers = [[NSMutableArray alloc] init];
  
        for (NSIndexPath *i in indices)
        {
            [userAnswers addObject:[NSNumber numberWithInt:i.row]];
        }
        
        /* Create a QuestionAnswer for and set it for the next view */
        LLQuestionAnswerViewController *vc = [segue destinationViewController];
        [vc setQuestionAnswer:[self.question getAnswer:userAnswers quizId:[[LLQuizHandler shared] currentQuizId]]];
    }
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPhone) {
        return (interfaceOrientation != UIInterfaceOrientationPortraitUpsideDown);
    } else {
        return YES;
    }
}

@end
