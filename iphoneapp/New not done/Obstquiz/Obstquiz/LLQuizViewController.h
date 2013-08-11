//
//  LLQuizViewController.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-13.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <MessageUI/MessageUI.h>
#import <MessageUI/MFMailComposeViewController.h>

@interface LLQuizViewController : UITableViewController<MFMailComposeViewControllerDelegate>
{
    IBOutlet UILabel *lblMessage;
}

@end
