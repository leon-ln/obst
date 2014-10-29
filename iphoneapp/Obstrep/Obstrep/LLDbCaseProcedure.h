//
//  LLDbCaseProcedure.h
//  Obstrep
//
//  Created by Leon Ljunggren on 2013-02-23.
//
//

#import <Foundation/Foundation.h>

@interface LLDbCaseProcedure : NSObject

@property (assign,readonly) int caseProcedureId;
@property (strong,readonly) NSString *description;
@property (assign,readonly) int globalRatingId;

-(id)initWithCaseProcedureId:(int)caseProcedureId description:(NSString*)description globalRatingId:(int)globalRatingId;

@end