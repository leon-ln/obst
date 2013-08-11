//
//  LLMasterViewController.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-08.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <MessageUI/MessageUI.h>
#import <MessageUI/MFMailComposeViewController.h>

@class LLCaseViewController;
@class LLCandidate;

@interface LLCandidatesViewController : UITableViewController<MFMailComposeViewControllerDelegate> {
    IBOutlet UILabel *lblMessage;
    IBOutlet UILabel *lblCandidates;
    IBOutlet UIBarButtonItem *btnAddCandidate;
    IBOutlet UISegmentedControl *segment;
}

@property (strong, nonatomic) LLCaseViewController *detailViewController;

@property (strong) NSMutableArray *candidates;

-(IBAction) segmentedControlIndexChanged;

@end
