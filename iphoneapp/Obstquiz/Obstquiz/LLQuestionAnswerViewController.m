//
//  LLQuestionAnswerViewController.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-12.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <QuartzCore/QuartzCore.h>
#import "LLQuestionAnswerViewController.h"
#import "LLQuestionViewController.h"
#import "LLLocalNotificationHandler.h"
#import "LLQuestionAnswer.h"
#import "LLQuizHandler.h"
#import "LLQuiz.h"
#import "LLUtil.h"

@implementation LLQuestionAnswerViewController

@synthesize questionAnswer = _questionAnswer;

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
	
    self.title = [NSString stringWithFormat:@"Answer %i",self.questionAnswer.index+1];
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (IBAction)nextAction:(id)sender
{
    if([[[LLQuizHandler shared] currentQuiz] hasNextQuestionForIndex:self.questionAnswer.index])
    {
        [self performSegueWithIdentifier:@"answerQuestion" sender:self];
    }
    else
    {
        [self performSegueWithIdentifier:@"answerReport" sender:self];
    }
}

#pragma mark - Table View

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section
{
    if(section == 0)
    {
        return @"You answered";
    }
    else if(section == 1)
    {
        return @"The correct answers are";
    }
    else
    {
        return @"Explanation";
    }
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return 3;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    if(section == 0)
    {
        return self.questionAnswer.getUserAnswerRows;
    }
    else if(section == 1)
    {
        return self.questionAnswer.getAnswerRows;
    }
    else
    {
        return 1;
    }
    
}

//- (UITableViewCell *)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
//{
//    if(indexPath.section == 0)
//    {
//        if([self.questionAnswer isCorrectForUserAnswerRowIndex:indexPath.row])
//        {
//            [cell setBackgroundColor:[UIColor clearColor]];
//            
//            CAGradientLayer *grad = [CAGradientLayer layer];
//            grad.frame = cell.bounds;
//            grad.colors = [NSArray arrayWithObjects:(id)[[UIColor colorWithRed:0.0 green:0.7 blue:0.0 alpha:0.4] CGColor], (id)[[UIColor colorWithRed:0 green:0.4 blue:0.2 alpha:1] CGColor], nil];
//            
//            [cell setBackgroundView:[[UIView alloc] init]];
//            [cell.backgroundView.layer insertSublayer:grad atIndex:0];
//            
////            CAGradientLayer *selectedGrad = [CAGradientLayer layer];
////            selectedGrad.frame = cell.bounds;
////            selectedGrad.colors = [NSArray arrayWithObjects:(id)[[UIColor whiteColor] CGColor], (id)[[UIColor grayColor] CGColor], nil];
////            
////            [cell setSelectedBackgroundView:[[UIView alloc] init]];
////            [cell.selectedBackgroundView.layer insertSublayer:selectedGrad atIndex:0];
//
//        }
//        else
//        {
//            [cell setBackgroundColor:[UIColor clearColor]];
//            
//            CAGradientLayer *grad = [CAGradientLayer layer];
//            grad.frame = cell.bounds;
//            grad.colors = [NSArray arrayWithObjects:(id)[[UIColor whiteColor] CGColor], (id)[[UIColor grayColor] CGColor], nil];
//            
//            [cell setBackgroundView:[[UIView alloc] init]];
//            [cell.backgroundView.layer insertSublayer:grad atIndex:0];
//        }
//            
//    }
//    else
//    {
//        [cell setBackgroundColor:[UIColor clearColor]];
//        
//        CAGradientLayer *grad = [CAGradientLayer layer];
//        grad.frame = cell.bounds;
//        grad.colors = [NSArray arrayWithObjects:(id)[[UIColor colorWithRed:0.0 green:0.7 blue:0.0 alpha:0.4] CGColor], (id)[[UIColor colorWithRed:0 green:0.4 blue:0.2 alpha:1] CGColor], nil];
//        
//        [cell setBackgroundView:[[UIView alloc] init]];
//        [cell.backgroundView.layer insertSublayer:grad atIndex:0];
//    }
//    
//    cell.detailTextLabel.textColor = [UIColor blackColor];
//    
//    return cell;
//}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    if(indexPath.section == 0)
    {
        return [self dealWithSectionOneTableView:tableView cellForRowAtIndexPath:indexPath];
    }
    else if(indexPath.section == 1)
    {
        return [self dealWithSectionTwoTableView:tableView cellForRowAtIndexPath:indexPath];
    }
    else
    {
        return [self dealWithSectionThreeTableView:tableView cellForRowAtIndexPath:indexPath];
    }
}



- (UITableViewCell *)dealWithSectionOneTableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *questionAnswerCell = @"questionAnswer";
    UITableViewCell *cell;
    
    cell = [tableView dequeueReusableCellWithIdentifier:questionAnswerCell];

    if (cell == nil)
    {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:questionAnswerCell];
    }

    cell.textLabel.text = [self.questionAnswer getOptionForUserAnswerRowIndex:indexPath.row];
    cell.detailTextLabel.text = [self.questionAnswer getTextForUserAnswerRowIndex:indexPath.row];
    
    // Make sure that the cell has the correct marking, oterwise it's lost as we scroll
    if([self.questionAnswer isCorrectForUserAnswerRowIndex:indexPath.row])
    {
        cell.accessoryView = [[ UIImageView alloc ] initWithImage:[UIImage imageNamed:@"greencheck.png" ]];
    }
    else
    {
        cell.accessoryView = [[ UIImageView alloc ] initWithImage:[UIImage imageNamed:@"redcross.png" ]];
    }
   
    
    //cell.detailTextLabel.textAlignment = UITextAlignmentLeft;
    cell.detailTextLabel.lineBreakMode = UILineBreakModeWordWrap;
    cell.detailTextLabel.numberOfLines = 0;
    cell.detailTextLabel.font = [UIFont fontWithName:@"Helvetica" size:17.0];
    
    return cell;

}

- (UITableViewCell *)dealWithSectionTwoTableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *questionAnswerCell = @"questionAnswer";
    UITableViewCell *cell;
    
    cell = [tableView dequeueReusableCellWithIdentifier:questionAnswerCell];

    if (cell == nil)
    {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:questionAnswerCell];
    }
        

    cell.textLabel.text = [self.questionAnswer getOptionForAnswerRowIndex:indexPath.row];
    cell.detailTextLabel.text = [self.questionAnswer getTextForAnswerRowIndex:indexPath.row];
    cell.accessoryView = [[ UIImageView alloc ] initWithImage:[UIImage imageNamed:@"greencheck.png" ]];
        
    //cell.detailTextLabel.textAlignment = UITextAlignmentLeft;
    cell.detailTextLabel.lineBreakMode = UILineBreakModeWordWrap;
    cell.detailTextLabel.numberOfLines = 0;
    cell.detailTextLabel.font = [UIFont fontWithName:@"Helvetica" size:17.0];
    
    return cell;
}

- (UITableViewCell *)dealWithSectionThreeTableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *questionExplanationCell = @"questionExplanation";
    UITableViewCell *cell;
    
    cell = [tableView dequeueReusableCellWithIdentifier:questionExplanationCell];

    if (cell == nil)
    {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:questionExplanationCell];
    }
    
    cell.textLabel.text = [self.questionAnswer explanation];
    
    //cell.detailTextLabel.textAlignment = UITextAlignmentLeft;
    cell.textLabel.lineBreakMode = UILineBreakModeWordWrap;
    cell.textLabel.numberOfLines = 0;
    cell.textLabel.font = [UIFont fontWithName:@"Helvetica" size:17.0];
    
    return cell;
}

- (CGFloat) tableView:(UITableView *)aTableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    NSString *cellText;
    
    if(indexPath.section == 0)
    {
        cellText = [self.questionAnswer getTextForUserAnswerRowIndex:indexPath.row];
    }
    else if(indexPath.section == 1)
    {
        cellText = [self.questionAnswer getTextForAnswerRowIndex:indexPath.row];
    }
    else
    {
        cellText = [self.questionAnswer explanation];
    }
    
    UIFont *cellFont = [UIFont fontWithName:@"Helvetica" size:17.0];
//    CGSize constraintSize = CGSizeMake(280.0f, MAXFLOAT);
//    CGSize labelSize = [cellText sizeWithFont:cellFont constrainedToSize:constraintSize lineBreakMode:UILineBreakModeWordWrap];
//    
//    return labelSize.height + 25;
    return [LLUtil heightForRowWithText:cellText font:cellFont] + 5;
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
    NSLog(@"Segue: %@",[segue identifier]);
    
    if ([[segue identifier] isEqualToString:@"answerQuestion"])
    {
        if([[[LLQuizHandler shared] currentQuiz] hasNextQuestionForIndex:self.questionAnswer.index])
        {
            /* Create a QuestionAnswer for and set it for the next view */
            LLQuestionViewController *vc = [segue destinationViewController];
            [vc setQuestion:[[[LLQuizHandler shared] currentQuiz] nextQuestionForIndex:self.questionAnswer.index]];
        }
        else
        {
            NSLog(@"LLQuestionAnswerViewControler.perpareForSegue: Tried to go to quiz with no questions");
        }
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
