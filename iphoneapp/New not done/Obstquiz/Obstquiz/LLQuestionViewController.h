//
//  LLMasterViewController.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-10.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <UIKit/UIKit.h>

@class LLDetailViewController;
@class LLQuestion;

@interface LLQuestionViewController : UITableViewController
{
    IBOutlet UIBarButtonItem *btnSubmit;
    NSCache *cellCache;
}

@property (strong, nonatomic)  LLQuestion *question;

@property (nonatomic, strong) NSMutableSet *mediaPlayers;

@end
