//
//  LLAddCandidateViewControler.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-11.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface LLAddCandidateViewControler  : UIViewController <UISplitViewControllerDelegate> {
    IBOutlet UITextField *txtFirstname;
    IBOutlet UITextField *txtLastname;
    IBOutlet UILabel *fillInWarning;
}

@end
