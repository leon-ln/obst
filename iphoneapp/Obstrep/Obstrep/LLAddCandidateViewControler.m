//
//  LLAddCandidateViewControler.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-11.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import "LLAddCandidateViewControler.h"
#import "LLCandidatesViewController.h"
#import "LLCandidate.h"
#import "LLViewData.h"
#import "LLSqlHandler.h"
#import "LLCommunicationHandler.h"
#import "LLUtil.h"

@implementation LLAddCandidateViewControler

CGFloat animatedDistance;
static const CGFloat KEYBOARD_ANIMATION_DURATION = 0.3;
static const CGFloat MINIMUM_SCROLL_FRACTION = 0.4;
static const CGFloat MAXIMUM_SCROLL_FRACTION = 0.8;
static const CGFloat PORTRAIT_KEYBOARD_HEIGHT = 216;
static const CGFloat LANDSCAPE_KEYBOARD_HEIGHT = 162;

-(LLCandidate*)saveCandidate
{
    NSString *firstname = [txtFirstname text];
    NSString *lastname = [txtLastname text];
    
    NSString *guid = [LLUtil getUUID];
    int hospitalId = [[LLCommunicationHandler shared] getCurrentHospitalId];
    
    LLCandidate *candidate = [[LLCandidate alloc] initWithFirstname:firstname lastname:lastname guid:guid hospitalId:hospitalId synced:0 lastActive:1];
    
    // Save candidate to the database
    [[LLSqlHandler shared] saveCandidate:candidate];
    
    // Push changes async to the server
    [[LLCommunicationHandler shared] pushSync];
    
    return candidate;
}

- (IBAction)save:(id)sender 
{
    // At least one of the fields need to be filled in
    if([txtFirstname text].length != 0 || [txtLastname text].length != 0)
    {
        fillInWarning.hidden = YES;
        
        LLCandidate *cand = [self saveCandidate];
        
        [[LLViewData shared] addCandidate:cand];
        
        [self.navigationController popToRootViewControllerAnimated:YES];
    }
    else {
        fillInWarning.hidden = NO;
    }
}

- (BOOL)isDeviceAniPad {
#ifdef UI_USER_INTERFACE_IDIOM
    return (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPad);
#else
    return NO;
#endif
}

- (void)textFieldDidBeginEditing:(UITextField *)textField
{
    if (![self isDeviceAniPad]) 
    {
        UIInterfaceOrientation orientation =
        [[UIApplication sharedApplication] statusBarOrientation];
        if (orientation != UIInterfaceOrientationPortrait &&
            orientation != UIInterfaceOrientationPortraitUpsideDown)
        {
            CGRect textFieldRect =
            [self.view.window convertRect:textField.bounds fromView:textField];
            CGRect viewRect =
            [self.view.window convertRect:self.view.bounds fromView:self.view];
            
            CGFloat midline = textFieldRect.origin.y + 0.5 * textFieldRect.size.height;
            CGFloat numerator = midline - viewRect.origin.y - MINIMUM_SCROLL_FRACTION * viewRect.size.height;
            CGFloat denominator = (MAXIMUM_SCROLL_FRACTION - MINIMUM_SCROLL_FRACTION) * viewRect.size.height;
            CGFloat heightFraction = numerator / denominator;
            
            if (heightFraction < 0.0)
            {
                heightFraction = 0.0;
            }
            else if (heightFraction > 1.0)
            {
                heightFraction = 1.0;
            }
            
            //        UIInterfaceOrientation orientation =
            //        [[UIApplication sharedApplication] statusBarOrientation];
            //        if (orientation == UIInterfaceOrientationPortrait ||
            //            orientation == UIInterfaceOrientationPortraitUpsideDown)
            //        {
            //            animatedDistance = floor(PORTRAIT_KEYBOARD_HEIGHT * heightFraction);
            //        }
            //        else
            //        {
            animatedDistance = floor(LANDSCAPE_KEYBOARD_HEIGHT * heightFraction);
            //        }
            
            CGRect viewFrame = self.view.frame;
            viewFrame.origin.y -= animatedDistance;
            
            [UIView beginAnimations:nil context:NULL];
            [UIView setAnimationBeginsFromCurrentState:YES];
            [UIView setAnimationDuration:KEYBOARD_ANIMATION_DURATION];
            
            [self.view setFrame:viewFrame];
            
            [UIView commitAnimations];
        }
    }
}

- (void)textFieldDidEndEditing:(UITextField *)textField
{
    CGRect viewFrame = self.view.frame;
    viewFrame.origin.y += animatedDistance;
    
    [UIView beginAnimations:nil context:NULL];
    [UIView setAnimationBeginsFromCurrentState:YES];
    [UIView setAnimationDuration:KEYBOARD_ANIMATION_DURATION];
    
    [self.view setFrame:viewFrame];
    
    [UIView commitAnimations];
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField
{
    [textField resignFirstResponder];
    return YES;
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
