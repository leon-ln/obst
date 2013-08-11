//
//  LLQuestionViewController.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-10.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLQuestionViewController.h"

#import "LLQuestionAnswerViewController.h"
#import "LLLocalNotificationHandler.h"
#import "LLQuestion.h"
#import "LLQuiz.h"
#import "LLQuizHandler.h"
#import "LLUtil.h"

@implementation LLQuestionViewController

@synthesize question = _question;

-(void)updateView
{
//    if([[LLCommunicationHandler shared] isLoggedIn])
//    {
        [self addData];
//        btnAddCandidate.enabled = YES;
//    }
//    else {
//        [lblMessage setText:@"Du må logge inn for å se kandidatene"];
//        btnAddCandidate.enabled = NO;
//    }
}

-(void)addData
{
//    [lblMessage setText:nil];
    
//    _candidates = [[LLViewData shared] candidates];
    
//    [_candidates sortUsingSelector:@selector(comparePrio:)];
    [self.tableView reloadData];
    
//    if([[[LLViewData shared] candidates] count] == 0)
//    {
//        [lblMessage setText:@"Klikk + for å legge til en ny kandidat"];
//    }
//    else {
//        [lblMessage setText:[NSString stringWithFormat:@"Operatør: %@", [[LLViewData shared] getOperatorNameFromIndex:[[LLCommunicationHandler shared] getCurrentOperatorId]]]];
//    }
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
    
    //[[LLLocalNotificationHandler shared] scheduleNotificationOn:[NSDate dateWithTimeIntervalSinceNow:20] text:@"Hello there, I am now" action:@"View" sound:nil launchImage:nil andInfo:nil];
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

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *questionTextCell = @"questionText";
    static NSString *questionOptionCell = @"questionOption";
    UITableViewCell *cell;
    
    if(indexPath.row == 0)
    {
        cell = [tableView dequeueReusableCellWithIdentifier:questionTextCell];
        
        if (cell == nil)
        {
            cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:questionTextCell];
        }
        
        cell.textLabel.text = [self.question getTextForRowIndex:indexPath.row];
        cell.textLabel.lineBreakMode = UILineBreakModeWordWrap;
        cell.textLabel.numberOfLines = 0;
        cell.textLabel.font = [UIFont fontWithName:@"Helvetica" size:17.0];
    }
    else
    {
        cell = [tableView dequeueReusableCellWithIdentifier:questionOptionCell];
        
        if (cell == nil)
        {
            cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:questionOptionCell];
        }
        
        cell.textLabel.text = [self.question getOptionForRowIndex:indexPath.row];
        cell.detailTextLabel.text = [self.question getTextForRowIndex:indexPath.row];
        //cell.detailTextLabel.textAlignment = UITextAlignmentLeft;
        cell.detailTextLabel.lineBreakMode = UILineBreakModeWordWrap;
        cell.detailTextLabel.numberOfLines = 0;
        cell.detailTextLabel.font = [UIFont fontWithName:@"Helvetica" size:17.0];
    }
    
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

- (CGFloat) tableView:(UITableView *)aTableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    NSString *cellText = [self.question getTextForRowIndex:indexPath.row];

    UIFont *cellFont = [UIFont fontWithName:@"Helvetica" size:17.0];
//    CGSize constraintSize = CGSizeMake(280.0f, MAXFLOAT);
//    CGSize labelSize = [cellText sizeWithFont:cellFont constrainedToSize:constraintSize lineBreakMode:UILineBreakModeWordWrap];
//
//    return labelSize.height + 20;
    return [LLUtil heightForRowWithText:cellText font:cellFont];
}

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
