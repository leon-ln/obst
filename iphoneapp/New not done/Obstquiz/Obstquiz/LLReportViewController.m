//
//  LLQuestionAnswerViewController.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-12.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <QuartzCore/QuartzCore.h>
#import "LLReportViewController.h"
#import "LLQuestionViewController.h"
#import "LLLocalNotificationHandler.h"
#import "LLQuestionAnswer.h"
#import "LLQuizHandler.h"
#import "LLQuiz.h"

@implementation LLReportViewController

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
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (IBAction)homeAction:(id)sender
{
    [self.navigationController popToRootViewControllerAnimated:YES];
}

#pragma mark - Table View

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section
{
    return @"Your score";
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    
    return 1;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return [self dealWithSectionOneTableView:tableView cellForRowAtIndexPath:indexPath];
}

- (UITableViewCell *)dealWithSectionOneTableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *questionAnswerCell = @"questionAnswer";
    UITableViewCell *cell;
    
    cell = [tableView dequeueReusableCellWithIdentifier:questionAnswerCell];
    
    if (cell == nil)
    {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:questionAnswerCell];
    }
    
    unsigned int score = [[[LLQuizHandler shared] currentQuiz] score];
    unsigned int numQs = [[[LLQuizHandler shared] currentQuiz] numQuestions];
    
    cell.textLabel.text = [NSString stringWithFormat:@"%i/%i",score,numQs];
    cell.textLabel.textAlignment = UITextAlignmentCenter;
    
    return cell;
    
}

- (CGFloat) tableView:(UITableView *)aTableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return 44;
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

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPhone) {
        return (interfaceOrientation != UIInterfaceOrientationPortraitUpsideDown);
    } else {
        return YES;
    }
}

@end
