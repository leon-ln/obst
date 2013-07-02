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
@property (strong,readonly) NSString *otext;

-(id)initWithCaseProcedureId:(int)caseProcedureId optionId:(int)optionId otext:(NSString*)otext;

@end