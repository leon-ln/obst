//
//  LLCaseTableViewController.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-18.
//
//

#import "LLCaseTableViewController.h"
#import "LLCase.h"
#import "LLCaseHead.h"
#import "LLSessionHandler.h"
#import "LLSession.h"

@interface LLCaseTableViewController ()
{
}

@end

@implementation LLCaseTableViewController

@synthesize cas = _cas;

- (id)initWithStyle:(UITableViewStyle)style
{
    self = [super initWithStyle:style];
    if (self) {
        // Custom initialization
    }
    return self;
}

-(void)viewWillAppear:(BOOL)animated
{
    int sessionId = [[[LLSessionHandler shared] currentSession] sessionId];
    int operatorId = [[[LLSessionHandler shared] currentSession] operatorId];
    NSString *candidateGuid = [[[LLSessionHandler shared] currentSession] candidateGuid];
    
    [self.cas loadWithSessionId:sessionId candidateGuid:candidateGuid opeartorId:operatorId tableView:self.tableView];
}

- (void)viewDidAppear:(BOOL)animated
{

}

- (void)viewDidLoad
{
    [super viewDidLoad];

    if(self.cas)
    {
        self.title = [NSString stringWithFormat:@"Case %i", ([self.cas index] + 1)];
        lblMessage.enabled = NO;
        lblMessage.hidden = YES;
        
        if([[[LLSessionHandler shared] currentSession] hasNextCaseForIndex:[self.cas index]])
        {
            btnNext.title = @"Next";
        }
        else
        {
            btnNext.title = @"Report";
        }
    }
    else
    {
        self.title = @"Error";
        lblMessage.enabled = YES;
        lblMessage.hidden = NO;
    }
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

- (IBAction)nextAction:(id)sender
{
    [[[LLSessionHandler shared] currentSession] saveStateWithCase:self.cas];
    
    if([[[LLSessionHandler shared] currentSession] hasNextCaseForIndex:[self.cas index]])
    {
        LLCaseTableViewController *vc = [[UIStoryboard storyboardWithName:@"MainStoryboard_iPhone" bundle:NULL] instantiateViewControllerWithIdentifier:@"Case"];
        
        id<LLCase> nextCase = [[[LLSessionHandler shared] currentSession] nextCaseForIndex:[self.cas index]];
        
        [vc setCas:nextCase];
        
        [self.navigationController pushViewController:vc animated:YES];
    }
    else
    {
        [self performSegueWithIdentifier:@"caseReport" sender:self];
    }

}

#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return [self.cas getNumSections];
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section
{
    return [self.cas getNameForSecion:section];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return [self.cas getNumRowsForSection:section];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return [self.cas tableView:tableView cellForRowAtIndexPath:indexPath];
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    [self.cas tableView:tableView didSelectRowAtIndexPath:indexPath];
}

- (void)tableView:(UITableView *)tableView didDeselectRowAtIndexPath:(NSIndexPath *)indexPath
{
    [self.cas tableView:tableView didDeselectRowAtIndexPath:indexPath];
}

- (CGFloat) tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return [self.cas tableView:tableView heightForRowAtIndexPath:indexPath];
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
