//
//  LLSummationViewController.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-20.
//
//

#import "LLSummationViewController.h"
#import "LLSession.h"
#import "LLSessionHandler.h"

@interface LLSummationViewController ()
{
    NSArray *answers;
    UIToolbar *toolbar;
}
@end

@implementation LLSummationViewController

- (id)initWithStyle:(UITableViewStyle)style
{
    self = [super initWithStyle:style];
    if (self) {
        // Custom initialization
    }
    return self;
}

-(void)viewWillDisappear:(BOOL)animated
{
    toolbar.hidden = YES;
}

- (void)viewWillAppear:(BOOL)animated
{
    [super viewDidAppear:animated];
    
    [self updateView];
    
    //Initialize the toolbar
    toolbar = [[UIToolbar alloc] init];
    toolbar.barStyle = UIBarStyleDefault;
    
    //Set the toolbar to fit the width of the app.
    [toolbar sizeToFit];
    
    //Caclulate the height of the toolbar CGFloat
    CGFloat toolbarHeight = [toolbar frame].size.height;
    
    //Get the bounds of the parent view
    CGRect rootViewBounds = self.parentViewController.view.bounds;
    
    //Get the height of the parent view.
    CGFloat rootViewHeight = CGRectGetHeight(rootViewBounds);
    
    //Get the width of the parent view,
    CGFloat rootViewWidth = CGRectGetWidth(rootViewBounds);
    
    //Create a rectangle for the toolbar
    CGRect rectArea = CGRectMake(0, rootViewHeight - toolbarHeight, rootViewWidth, toolbarHeight);
    
    //Reposition and resize the receiver
    [toolbar setFrame:rectArea];
    
    UIBarButtonItem *btnReport = [[UIBarButtonItem alloc] initWithTitle:@"Report" style:UIBarButtonItemStyleBordered target:self action:@selector(reportAction:)];
    btnReport.width = 305;
    UIBarButtonItem *flexibleSpace = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil];
    [toolbar setItems:[NSArray arrayWithObjects:flexibleSpace, btnReport, flexibleSpace, nil]];

    //Add the toolbar as a subview to the navigation controller.
    [self.navigationController.view addSubview:toolbar];
}

- (IBAction)reportAction:(id)sender
{
    NSArray *indices = [self.tableView indexPathsForSelectedRows];
    
    NSMutableArray *skipped = [[NSMutableArray alloc] init];
    NSMutableArray *unskipped = [[NSMutableArray alloc] init];
    
    for (int i = 0; i < [answers count]; i++)
    {
        if([self isSelectedIndex:i selected:indices])
        {
            [unskipped addObject:[answers objectAtIndex:i]];
        }
        else
        {
            [skipped addObject:[answers objectAtIndex:i]];
        }
    }
    
    [[[LLSessionHandler shared] currentSession] setCompletedWithSkipped:skipped unskipped:unskipped];
    
    NSLog(@"Objects to remove: %@", skipped);
    NSLog(@"Objects to keep: %@", unskipped);
    
    [self.navigationController popToRootViewControllerAnimated:YES];
}

-(BOOL)isSelectedIndex:(int)index selected:(NSArray*)selected
{
    for (NSIndexPath *ind in selected)
    {
        if(ind.row == index)
        {
            return YES;
        }
    }
    
    return NO;
}

- (IBAction)homeAction:(id)sender
{
    [self.navigationController popToRootViewControllerAnimated:YES];
}

- (void)viewDidLoad
{
    [super viewDidLoad];

    [self updateView];
}

-(void)updateView
{
    answers = [[[LLSessionHandler shared] currentSession] hasAnswers];
 
    int index = 0;
    for (NSNumber *num in answers)
    {
        [self.tableView selectRowAtIndexPath:[NSIndexPath indexPathForRow:index inSection:0] animated:NO scrollPosition:0];
        
        index++;
    }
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

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return [answers count];
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *cellIdentifier = @"reportCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellIdentifier];
    if (cell == nil)
    {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:cellIdentifier];
    }
    
    NSNumber *caseIndex = [answers objectAtIndex:indexPath.row];
    
    cell.textLabel.text = [[[LLSessionHandler shared] currentSession] getTitleForCaseIndex:[caseIndex integerValue]];
    
    return cell;
}

- (NSString *)tableView:(UITableView *)tableView titleForHeaderInSection:(NSInteger)section
{
    return @"Cases to save, you can deselect induvidual cases if you don't wish to save them";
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
