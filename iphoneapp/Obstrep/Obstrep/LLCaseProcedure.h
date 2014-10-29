//
//  LLCaseProcedure.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-19.
//
//

#import <Foundation/Foundation.h>
#import "LLCase.h"


@interface LLCaseProcedure : NSObject<LLCase>

@property (assign,readonly) int caseId;
@property (strong,readonly) NSString *description;
@property (strong,readonly) NSArray *options;
@property (assign,readonly) int index;
@property (assign,readonly) int globalRatingId;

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

-(id)initWithId:(int)caseId description:(NSString*)description options:(NSArray*)options index:(int)index globalRatingId:(int)globalRatingId;

@end
