//
//  LLSessionsViewController.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-18.
//
//

#import <UIKit/UIKit.h>

@class LLCandidate;

@interface LLSessionsViewController : UITableViewController
{
    IBOutlet UISegmentedControl *segment;
}

@property (strong, nonatomic) LLCandidate *candidate;

-(IBAction) segmentedControlIndexChanged;

@end
