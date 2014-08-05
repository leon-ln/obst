//
//  LLCaseProcedureOption.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-23.
//
//

#import <Foundation/Foundation.h>

@interface LLDbCaseProcedureOption : NSObject

@property (assign,readonly) int caseProcedureId;
@property (assign,readonly) int optionId;
@property (assign,readonly) int subId;
@property (strong,readonly) NSString *otext;

- (NSComparisonResult)compare:(LLDbCaseProcedureOption *)otherObject;

- (id)initWithCaseProcedureId:(int)caseProcedureId optionId:(int)optionId subId:(int)subId otext:(NSString*)otext;

@end