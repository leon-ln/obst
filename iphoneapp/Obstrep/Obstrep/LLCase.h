//
//  LLCase.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-18.
//
//

#import <Foundation/Foundation.h>
#import "ActionSheetPicker.h"

@protocol LLCase <NSObject>

@property (assign,readonly) int index;

-(int)getNumRowsForSection:(int)section;
-(int)getNumSections;

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath;
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath;
- (void)tableView:(UITableView *)tableView didDeselectRowAtIndexPath:(NSIndexPath *)indexPath;
- (CGFloat) tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath;

-(NSString*)getNameForSecion:(int)section;

-(NSString*)getCaseTitle;

-(void)loadWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId tableView:(UITableView*)tableView;

-(void)saveWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId;

-(void)skipped:(int)skipped sessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId;

-(BOOL)hasAnswerWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId;

@end
