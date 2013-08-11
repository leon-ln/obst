//
//  LLCaseTableViewController.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-18.
//
//

#import <UIKit/UIKit.h>
#import "LLCase.h"

@interface LLCaseTableViewController : UITableViewController
{
    IBOutlet UIBarButtonItem *btnNext;
    IBOutlet UILabel *lblMessage;
}

@property (strong, nonatomic) id<LLCase> cas;

- (IBAction)nextAction:(id)sender;

@end
