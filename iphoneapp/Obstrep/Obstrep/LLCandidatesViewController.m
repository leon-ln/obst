//
//  LLMasterViewController.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-08.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import "LLCandidatesViewController.h"

#import "LLCandidate.h"
#import "LLCaseHead.h"
#import "LLViewData.h"
#import "LLCommunicationHandler.h"
#import "LLSqlHandler.h"
#import "LLUtil.h"
#import "LLSessionsViewController.h"

@interface LLCandidatesViewController ()

@end

@implementation LLCandidatesViewController

@synthesize candidates = _candidates;

@synthesize detailViewController = _detailViewController;


- (void)awakeFromNib
{
    [self updateView];
    
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad) {
        self.clearsSelectionOnViewWillAppear = NO;
        //self.contentSizeForViewInPopover = CGSizeMake(320.0, 600.0);
    }
    
    [super awakeFromNib];
}

-(void)viewWillAppear:(BOOL)animated
{
    // Load currentuser and sync
    //[[LLCommunicationHandler shared] asyncData];
}

- (void)viewDidAppear:(BOOL)animated 
{
    [super viewDidAppear:animated];
    
    [lblMessage setText:@"Laster data..."];
    dispatch_async(dispatch_get_main_queue(), ^{
    [UIApplication sharedApplication].networkActivityIndicatorVisible = TRUE;
    
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
        [[LLCommunicationHandler shared] asyncData];
        
        dispatch_async(dispatch_get_main_queue(), ^{
            [self updateView];
            
            [UIApplication sharedApplication].networkActivityIndicatorVisible = FALSE;
        });
    });
    });
    
    segment.selectedSegmentIndex = 0;
}

- (void)viewDidLoad
{
    [super viewDidLoad];

    UIBarButtonItem *loginButton = [[UIBarButtonItem alloc] initWithTitle:@"Login" 
                                                                         style:UIBarButtonItemStylePlain 
                                                                        target:self 
                                                                        action:@selector(login)];
    self.navigationItem.leftBarButtonItem = loginButton;
    
    self.detailViewController = (LLCaseViewController *)[[self.splitViewController.viewControllers lastObject] topViewController];
    
    self.title = @"Kandidater";
    
    [_candidates sortUsingSelector:@selector(comparePrio:)];
    [self.tableView reloadData];
}

-(void)updateView
{
    [self updateViewWithMessage:nil];
}

-(void)updateViewWithMessage:(NSString*)message
{
    if([[LLCommunicationHandler shared] isLoggedIn])
    {
        [self addDataWithMessage:message];
        btnAddCandidate.enabled = YES;
    }
    else {
        [lblMessage setText:@"Du må logge inn for å se kandidatene"];
        btnAddCandidate.enabled = NO;
    }
    
    if([[LLCommunicationHandler shared] haveConnection])
    {
        lblCandidates.text = @"Kandidater";
    }
    else
    {
        lblCandidates.text = @"Kandidater (offline)";
    }
}

-(void)addDataWithMessage:(NSString*)message
{
    [lblMessage setText:nil];
    
    _candidates = [[LLViewData shared] candidates];
    
    [_candidates sortUsingSelector:@selector(comparePrio:)];
    [self.tableView reloadData];
    
    if([[[LLViewData shared] candidates] count] == 0)
    {
        NSString *text = @"Klikk + for å legge til en ny kandidat";
        
        if(message != nil)
        {
            text = [NSString stringWithFormat:@"%@\n%@",text,message];
        }
        
        [lblMessage setText:text];
    }
    else
    {
        NSString *text = [NSString stringWithFormat:@"Operatør: %@", [[LLViewData shared] getOperatorNameFromIndex:[[LLCommunicationHandler shared] getCurrentOperatorId]]];
        
        if(message != nil)
        {
            text = [NSString stringWithFormat:@"%@\n%@",text,message];
        }
        
        NSLog(@"text=%@ message=%@",text,message);
        
        [lblMessage setText:text];
    }
}

- (void)viewDidUnload
{
    [super viewDidUnload];
    // Release any retained subviews of the main view.
}

- (BOOL)shouldAutorotateToInterfaceOrientation:(UIInterfaceOrientation)interfaceOrientation
{
    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPhone) {
        return (interfaceOrientation != UIInterfaceOrientationPortraitUpsideDown);
    } else {
        return YES;
    }
}

- (void)addObject:(LLCandidate*)cand
{
    if (!_candidates) {
        _candidates = [[NSMutableArray alloc] init];
    }
    
    if(![_candidates containsObject:cand])
    {
        [_candidates insertObject:cand atIndex:0];
        
        NSIndexPath *indexPath = [NSIndexPath indexPathForRow:0 inSection:0];
        
        [self.tableView insertRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationAutomatic];
    }
}

-(void)login
{
    [self loginWithTitle:@"Login"];
}

-(void)loginWithTitle:(NSString*)title
{    
    UIAlertView *myAlertView = [[UIAlertView alloc] initWithTitle:title message:nil delegate:self cancelButtonTitle:@"Cancel" otherButtonTitles:@"OK", nil];

    [myAlertView setAlertViewStyle:UIAlertViewStyleLoginAndPasswordInput];
    [myAlertView show];
}

//- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
- (void)alertView:(UIAlertView *)alertView didDismissWithButtonIndex:(NSInteger)buttonIndex
{
    NSString *title = [alertView buttonTitleAtIndex:buttonIndex];
    
    if([title isEqualToString:@"OK"])
    {
        UITextField *username = [alertView textFieldAtIndex:0];
        UITextField *password = [alertView textFieldAtIndex:1];
        
        // If the user enters maildb/yes as username/password we mail the database file to leon/lars
        // else just do the regular login.
        BOOL mailUsername = [@"maildb" caseInsensitiveCompare:username.text] == NSOrderedSame;
        BOOL mailPassword = [@"yes" caseInsensitiveCompare:password.text] == NSOrderedSame;
        
        if(mailUsername && mailPassword)
        {
            [self mailDatabase];
        }
        else
        {
            UIAlertView *loggingInMessage = [[UIAlertView alloc] initWithTitle:@"Logging in..." message:nil delegate:nil cancelButtonTitle:nil otherButtonTitles:nil];
            [UIApplication sharedApplication].networkActivityIndicatorVisible = TRUE;
            [loggingInMessage show];
            
            dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
                
                NSInteger responseCode = 0;
                BOOL loggedin = [[LLCommunicationHandler shared] loginWithUsername:username.text password:password.text responseCode:&responseCode];
                
                dispatch_async(dispatch_get_main_queue(), ^{
                    
                    [loggingInMessage dismissWithClickedButtonIndex:0 animated:YES];
                    [UIApplication sharedApplication].networkActivityIndicatorVisible = FALSE;
                
                    if(loggedin)
                    {
                        [lblMessage setText:@"Laster data fra serveren..."];
                        
                        [[LLViewData shared] loadData];
                        [self updateViewWithMessage:@"Laster data fra serveren i bakgrunnen..."];
                        
//                        UIActivityIndicatorView *indicator = [[UIActivityIndicatorView alloc]initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleGray];
//                        indicator.frame = CGRectMake(0.0, 0.0, 40.0, 40.0);
//                        indicator.center = self.view.center;
//                        [self.view addSubview:indicator];
//                        [indicator bringSubviewToFront:self.view];
                        [UIApplication sharedApplication].networkActivityIndicatorVisible = TRUE;
                        
//                        [indicator startAnimating];
                        
                        [[LLCommunicationHandler shared] asyncDataWithCallback:^{
                            [[LLViewData shared] loadData];
                            
                            dispatch_async(dispatch_get_main_queue(), ^{
                                [self updateView];
                                [UIApplication sharedApplication].networkActivityIndicatorVisible = FALSE;
                            });
//                            [indicator stopAnimating];
//                            [UIApplication sharedApplication].networkActivityIndicatorVisible = FALSE;
                        }];
                    }
                    else
                    {
                        NSLog(@"LOGIN FAILED: %zd",responseCode);
                        if(responseCode == 400)
                        {
                            [self loginWithTitle:@"Feil brukernavn/passord"];
                        }
                        else
                        {
                            [self loginWithTitle:@"Kan ikke kontakte serveren. Er nettverket opp?"];
                        }
                    }
                });
            });
        }
    }
}

-(void)mailDatabase
{
    if ([MFMailComposeViewController canSendMail])
    {
        MFMailComposeViewController *mailController = [[MFMailComposeViewController alloc] init];
        
        NSString *operatorName = [[LLViewData shared] getOperatorNameFromIndex:[[LLCommunicationHandler shared] getCurrentOperatorId]];
        NSString *body = [NSString stringWithFormat:@"Database dump from %@",operatorName];
        
        mailController.mailComposeDelegate = self;
        [mailController setSubject:@"Obstrep databasedump"];
        [mailController setMessageBody:body isHTML:NO];
        [mailController setToRecipients:[NSArray arrayWithObjects:@"leon@2ldev.com",@"lars@2ldev.com",nil]];
        
        NSString *path = [[LLSqlHandler shared] getDatabasePath];
        NSData *myData = [NSData dataWithContentsOfFile:path];
        
        [mailController addAttachmentData:myData mimeType:@"application/x-sqlite3" fileName:path];
        
        NSString *log = [LLUtil spyOnLogWithApplicationName:@"Obstrep"];
        NSData *logData = [NSData dataWithBytes: [log UTF8String]
                                         length: [log lengthOfBytesUsingEncoding:NSUTF8StringEncoding]];
        
        [mailController addAttachmentData:logData mimeType:@"text/text" fileName:@"consolelog.txt"];
        
        
        [self presentViewController:mailController animated:YES completion:nil];
    }
}

-(void)mailComposeController:(MFMailComposeViewController*)controller didFinishWithResult:(MFMailComposeResult)result error:(NSError*)error
{
    [self dismissViewControllerAnimated:YES completion:nil];
}


#pragma mark - Table View

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return _candidates.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"CandidateCell"];
    LLCandidate *candidate = [self.candidates objectAtIndex:indexPath.row];
    
    cell.textLabel.text = [NSString stringWithFormat:@"%@ %@", [candidate firstname], [candidate lastname]];
    
    return cell;
}

- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    // Return NO if you do not want the specified item to be editable.
    return NO;
}

- (void)tableView:(UITableView *)tableView commitEditingStyle:(UITableViewCellEditingStyle)editingStyle forRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (editingStyle == UITableViewCellEditingStyleDelete) {
        [_candidates removeObjectAtIndex:indexPath.row];
        [tableView deleteRowsAtIndexPaths:[NSArray arrayWithObject:indexPath] withRowAnimation:UITableViewRowAnimationFade];
    } else if (editingStyle == UITableViewCellEditingStyleInsert) {
        // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view.
    }
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
}

- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    if ([[segue identifier] isEqualToString:@"showSessions"]) {
        NSIndexPath *indexPath = [self.tableView indexPathForSelectedRow];
        LLCandidate *candidate = [_candidates objectAtIndex:indexPath.row];
        
        LLSessionsViewController *vc = [segue destinationViewController];
        [vc setCandidate:candidate];
    }
}

-(IBAction) segmentedControlIndexChanged
{
    switch (segment.selectedSegmentIndex) 
    {
        case 0:
            [_candidates sortUsingSelector:@selector(comparePrio:)];
            [self.tableView reloadData];
            break;
        case 1:
            [_candidates sortUsingSelector:@selector(compareAlpha:)];
            [self.tableView reloadData];
            break;
        default:
            break;
    }
}

@end
