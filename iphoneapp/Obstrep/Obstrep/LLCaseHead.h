//
//  LLCandidateCase.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-08.
//  Copyright (c) 2012 2L Development. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "ActionSheetPicker.h"
#import "LLCase.h"

@class LLCandidateCaseHead;

@interface LLCaseHead : NSObject<LLCase>

@property (assign) int caseId;
@property (assign) int fixStation;
@property (assign) int fixPosition;
@property (strong) NSString *description;
@property (assign,readonly) int index;

-(int)getNumRowsForSection:(int)section;
-(int)getNumSections;

-(NSString*)getNameForSecion:(int)section;

-(NSString*)getCaseTitle;

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath;
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath;
- (void)tableView:(UITableView *)tableView didDeselectRowAtIndexPath:(NSIndexPath *)indexPath;
- (CGFloat) tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath;

-(void)loadWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId tableView:(UITableView*)tableView;

-(void)saveWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId;

-(void)skipped:(int)skipped sessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId;

-(BOOL)hasAnswerWithSessionId:(int)sessionId candidateGuid:(NSString*)candidateGuid opeartorId:(int)operatorId;

-(id)initWithId:(int)caseId fixStation:(int)fixStation fixPosition:(int)fixPosition description:(NSString*)description index:(int)index;

@end
