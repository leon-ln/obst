//
//  LLSessionsViewController.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-18.
//
//

#import "LLSessionsViewController.h"
#import "LLSessionHandler.h"
#import "LLCandidate.h"
#import "LLSessionState.h"
#import "LLCaseTableViewController.h"
#import "LLSqlHandler.h"

@interface LLSessionsViewController ()
{
    NSArray *availableSessions;
}

@end

@implementation LLSessionsViewController

@synthesize candidate = _candidate;

- (id)initWithStyle:(UITableViewStyle)style
{
    self = [super initWithStyle:style];
    if (self) {
        // Custom initialization
    }
    return self;
}

-(void)loadData
{
    availableSessions = [[LLSessionHandler shared] getSessionsForCandidateGuid:self.candidate.guid onlyOpen:YES];
}

-(void)viewWillAppear:(BOOL)animated
{
    [self loadData];
    
    [self.tableView reloadData];
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    
    self.title = [NSString stringWithFormat:@"%@ %@", [self.candidate firstname], [self.candidate lastname]];
    NSLog(@"Candidate guid: %@",self.candidate.guid);
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return 1;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section
{
    return [NSString stringWithFormat:@"%@ %@", [self.candidate firstname], [self.candidate lastname]];
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return [availableSessions count] + 1;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *cellIdentifier = @"sessionCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellIdentifier];
    if (cell == nil)
    {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:cellIdentifier];
    }
    
    if(indexPath.row == 0)
    {
        int sessionId = [[LLSqlHandler shared] getNextSessionIdForCandidate:self.candidate.guid];
        
        if (sessionId > 0)
        {
            cell.textLabel.text = @"New session";
            cell.userInteractionEnabled = YES;
        }
        else
        {
            cell.textLabel.text = @"No new sessions available";
            cell.userInteractionEnabled = NO;
        }
    }
    else
    {
        LLSessionState *state = [availableSessions objectAtIndex:indexPath.row-1];

        cell.textLabel.text = [state getName];
        cell.userInteractionEnabled = YES;
        
        if(state.finished > 0)
        {
            cell.accessoryType = UITableViewCellAccessoryCheckmark;
        }
        else
        {
            cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
        }
    }
    
    return cell;
}

- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    if ([[segue identifier] isEqualToString:@"sessionCase"])
    {
        NSIndexPath *index = [self.tableView indexPathForSelectedRow];
        
        id<LLCase> cas = nil;
        
        if(index.row == 0)
        {
            cas = [[LLSessionHandler shared] startSessionNewForCandidateGuid:self.candidate.guid];
        }
        else
        {
            cas = [[LLSessionHandler shared] startSessionWithSessionState:[availableSessions objectAtIndex:index.row-1]];
            
            if(!cas)
            {
                NSLog(@"Did not get a case from session state: %@", [availableSessions objectAtIndex:index.row-1]);
            }
        }
        
        if(cas)
        {
            LLCaseTableViewController *vc = [segue destinationViewController];
            [vc setCas:cas];
        }
        else
        {
            NSLog(@"Did not get a case from session, selected row = %li", (long)index.row);
        }
    }
}

-(IBAction) segmentedControlIndexChanged
{
    switch (segment.selectedSegmentIndex)
    {
        case 0:
            availableSessions = [[LLSessionHandler shared] getSessionsForCandidateGuid:self.candidate.guid onlyOpen:YES];
            [self.tableView reloadData];
            break;
        case 1:
            availableSessions = [[LLSessionHandler shared] getSessionsForCandidateGuid:self.candidate.guid onlyOpen:NO];
            [self.tableView reloadData];
            break;
        default:
            break;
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
