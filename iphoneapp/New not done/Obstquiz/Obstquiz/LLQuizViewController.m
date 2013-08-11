//
//  LLQuestionViewController.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-10.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLQuizViewController.h"

#import "LLQuestionViewController.h"
#import "LLLocalNotificationHandler.h"
#import "LLQuestion.h"
#import "LLQuizHandler.h"
#import "LLQuiz.h"
#import "LLCommunicationHandler.h"
#import "LLSqlHandler.h"
#import "LLUtil.h"

@interface LLQuizViewController()
{
    BOOL showData;
}

@end

@implementation LLQuizViewController



-(void)updateView
{
    NSLog(@"Uppadating view");
    
    if([[LLCommunicationHandler shared] isLoggedIn])
    {
        [[LLCommunicationHandler shared] asyncData];
        
        showData = YES;
        
        // Load any new quizes that might have come
        [[LLQuizHandler shared] updateQuizzes];
        
        [lblMessage setText:[NSString stringWithFormat:@"User: %@", [[LLCommunicationHandler shared] currentUsername]]];
        [self.tableView reloadData];
    }
    else
    {
        showData = NO;
        [lblMessage setText:@"You have to log in to see the quizzes"];
    }
}

-(void)viewWillAppear:(BOOL)animated
{
    [self updateView];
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
	
    UIBarButtonItem *loginButton = [[UIBarButtonItem alloc] initWithTitle:@"Login"
                                                                    style:UIBarButtonItemStylePlain
                                                                   target:self
                                                                   action:@selector(login)];
    self.navigationItem.leftBarButtonItem = loginButton;
}

- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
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

- (void)alertView:(UIAlertView *)alertView clickedButtonAtIndex:(NSInteger)buttonIndex
{
    NSString *title = [alertView buttonTitleAtIndex:buttonIndex];
    
    if([title isEqualToString:@"OK"])
    {
        UITextField *username = [alertView textFieldAtIndex:0];
        UITextField *password = [alertView textFieldAtIndex:1];
        
        // If the user enters maildb/yes as username/password we mail the database file to leon/lars
        // else just do the regular login.
        BOOL mailUsername = [@"maildb" caseInsensitiveCompare:username.text] == NSOrderedSame;
        BOOL mailPassowrd = [@"yes" caseInsensitiveCompare:password.text] == NSOrderedSame;
        
        if(mailUsername && mailPassowrd)
        {
            [self mailDatabase];
        }
        else
        {
            BOOL loggedin = [[LLCommunicationHandler shared] loginWithUsername:username.text password:password.text];
            
            if(loggedin)
            {
                // Wait for data to sync, it'll do a async again, but then everything has already loaded
                [[LLCommunicationHandler shared] syncData];
                
                [self updateView];
            }
            else
            {
                [self loginWithTitle:@"Feil brukernavn/passord"];
            }
        }
    }
}

-(void)mailDatabase
{
    if ([MFMailComposeViewController canSendMail])
    {
        MFMailComposeViewController *mailController = [[MFMailComposeViewController alloc] init];
        
        NSString *operatorName = [[LLCommunicationHandler shared] currentUsername];
        NSString *body = [NSString stringWithFormat:@"Database dump from %@",operatorName];
        
        mailController.mailComposeDelegate = self;
        [mailController setSubject:@"Obstquiz databasedump"];
        [mailController setMessageBody:body isHTML:NO];
        [mailController setToRecipients:[NSArray arrayWithObjects:@"leon@2ldev.com",@"lars@2ldev.com",nil]];
        
        NSString *path = [[LLSqlHandler shared] getDatabasePath];
        NSData *myData = [NSData dataWithContentsOfFile:path];
        
        [mailController addAttachmentData:myData mimeType:@"application/x-sqlite3" fileName:path];
        
        NSString *log = [LLUtil spyOnLogWithApplicationName:@"Obstquiz"];
        NSData *logData = [NSData dataWithBytes: [log UTF8String]
                                         length: [log lengthOfBytesUsingEncoding:NSUTF8StringEncoding]];
        
        [mailController addAttachmentData:logData mimeType:@"text/text" fileName:@"consolelog.txt"];
        
        
        [self presentModalViewController:mailController animated:YES];
    }
}

-(void)mailComposeController:(MFMailComposeViewController*)controller didFinishWithResult:(MFMailComposeResult)result error:(NSError*)error
{
    [self dismissModalViewControllerAnimated:YES];
}

#pragma mark - Table View

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    if(showData)
    {
        return [[LLQuizHandler shared] numQuizzes];
    }
    
    return 0;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    static NSString *questionTextCell = @"quizText";
    
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:questionTextCell];
        
    if (cell == nil)
    {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:questionTextCell];
    }

    cell.textLabel.text = [[LLQuizHandler shared] quizNameForIndex:indexPath.row];
    
    if([[LLQuizHandler shared] isCompletedForIndex:indexPath.row])
    {
        cell.accessoryView = [[ UIImageView alloc ] initWithImage:[UIImage imageNamed:@"greencheck.png" ]];
    }
    else
    {
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
        cell.accessoryView = nil;
    }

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
    return path;
}

- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender
{
    if ([[segue identifier] isEqualToString:@"quizQuestion"])
    {
        /* Get the user's quiz selection */
        NSIndexPath *index = [self.tableView indexPathForSelectedRow];
        
        [[LLQuizHandler shared] setCurrentQuizByIndex:index.row];
        
        if([[[LLQuizHandler shared] currentQuiz] numQuestions] > 0)
        {
            /* Create a QuestionAnswer for and set it for the next view */
            LLQuestionViewController *vc = [segue destinationViewController];
            [vc setQuestion:[[[LLQuizHandler shared] currentQuiz] startQuiz]];
        }
        else
        {
            NSLog(@"LLQuizViewControler.perpareForSegue: Tried to go to quiz with no questions");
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

- (void)becomeActive:(NSNotification *)notification
{
    [self updateView];
}

- (id) initWithCoder:(NSCoder *) coder
{
    if (self = [super initWithCoder:coder])
    {
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(becomeActive:)
                                                     name:UIApplicationDidBecomeActiveNotification
                                                   object:nil];
    }
    
    return self;
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

@end
