//
//  LLCaseProcedureOption.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2014-04-18.
//
//

#import "LLCaseProcedureOption.h"
#import "LLDbCaseProcedureOption.h"

@implementation LLCaseProcedureOption

@synthesize optionId = _optionId, text = _text, subOptions = _subOptions, actionPicker = _actionPicker;

-(BOOL)isSimple
{
    return [self.subOptions count] == 0;
}

- (NSComparisonResult)compare:(LLCaseProcedureOption *)otherObject
{
    if (self.optionId > otherObject.optionId) {
        return (NSComparisonResult)NSOrderedDescending;
    }
    
    if (self.optionId < otherObject.optionId) {
        return (NSComparisonResult)NSOrderedAscending;
    }
    
    return (NSComparisonResult)NSOrderedSame;
}


- (NSString *)description {
    return [NSString stringWithFormat: @"LLCaseProcedureOption: optionId=%d text=%@ subOptions=%@", _optionId, _text, _subOptions];
}

-(id)initWithId:(int)optionId options:(NSArray*)options
{
    if((self = [super init]))
    {
        _optionId = optionId;
        
        NSMutableArray *tmpOpts = [[NSMutableArray alloc] init];
        
        for(LLDbCaseProcedureOption *opt in options)
        {
            if([opt subId] == 0)
            {
                _text = [opt otext];
            }
            else
            {
                [tmpOpts addObject:opt];
            }
        }
        
        NSMutableArray *opts = [[NSMutableArray alloc] init];
        
        for(LLDbCaseProcedureOption *opt in [tmpOpts sortedArrayUsingSelector:@selector(compare:)])
        {
            [opts addObject:opt.otext];
        }
        
        _subOptions = opts;
        
        _actionPicker = [[ActionSheetPickerCustomDelegate alloc] initWithName:_text options:_subOptions];
    }
    
    return self;
}

@end
