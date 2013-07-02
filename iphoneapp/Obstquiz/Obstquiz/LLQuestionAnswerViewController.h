//
//  LLQuestionAnswerViewController.h
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-12.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import <UIKit/UIKit.h>

@class LLQuestionAnswer;

@interface LLQuestionAnswerViewController : UITableViewController
{
    IBOutlet UIBarButtonItem *btnNext;
}

@property (strong)  LLQuestionAnswer *questionAnswer;

@end
