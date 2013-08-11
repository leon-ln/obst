//
//  LLTranslationTable.m
//  Obstrep
//
//  Created by Leon Ljunggren on 2012-08-09.
//  Copyright (c) 2012 __MyCompanyName__. All rights reserved.
//

#import "LLTranslationTable.h"

@implementation LLTranslationTable

@synthesize stations, positions, longPositions;

- (NSString*)stationIndexToString:(int)index
{
    if(index >= 0 && index < [stations count])
    {
        return [stations objectAtIndex:index];
    }
    else
    {
        NSLog(@"Ilegal station index: %i", index);
        return @"error";
    }
}

- (NSString*)positionIndexToString:(int)index
{
    if(index >= 0 && index < [positions count])
    {
        return [positions objectAtIndex:index];
    }
    else
    {
        NSLog(@"Ilegal position index: %i", index);
        return @"error";
    }
}

- (NSString*)longPositionIndexToString:(int)index
{
    if(index >= 0 && index < [longPositions count])
    {
        return [longPositions objectAtIndex:index];
    }
    else
    {
        NSLog(@"Ilegal position index: %i", index);
        return @"error";
    }
}

#pragma mark Singleton Methods

+ (id)shared {
    static LLTranslationTable *sharedTT = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedTT = [[self alloc] init];
    });
    return sharedTT;
}

- (id)init {
    if (self = [super init]) {
        stations = [NSArray arrayWithObjects: @"-5", @"-4", @"-3", @"-2", @"-1", @"0", @"1", @"2", @"3", @"4", @"5", nil];
        positions = [NSArray arrayWithObjects: 
                     @"D.O.A. kl 12", 
                     @"L.O.A. kl 1",
                     @"L.O.A kl 2",
                     @"R.O.A kl 10",
                     @"R.O.A. kl 11",
                     @"D.O.P. kl 6",
                     @"L.O.P. kl 4 ",
                     @"L.O.P. kl 5",
                     @"R.O.P. kl 7",
                     @"R.O.P. kl 8",
                     @"L.O.T. kl 3",
                     @"R.O.T kl 9",
                     @"D. sinciput A. kl 12",
                     @"L. sinciput A. kl 1",
                     @"L. sinciput A. kl 2",
                     @"R. sinciput A. kl 10",
                     @"R. sinciput A. kl 11",
                     @"D. sinciput P. kl 6",
                     @"L. sinciput P. kl 4",
                     @"L. sinciput P. kl 5",
                     @"R. sinciput P. kl 7",
                     @"R. sinciput P. kl 8",
                     @"L. sinciput T. kl 3",
                     @"R. sinciput T. kl 9",
                     @"D. brow A. kl 12",
                     @"L. brow A. kl 1",
                     @"L. brow A. kl 2",
                     @"R. brow A. kl 10",
                     @"R. brow A. kl 11",
                     @"D. brow P. kl 6",
                     @"L. brow P. kl 4",
                     @"L. brow P. kl 5",
                     @"R. brow P. kl 7",
                     @"R. brow P. kl 8",
                     @"L. brow T. kl 3",
                     @"R. brow T. kl 9",
                     @"D. mento A. kl 12",
                     @"L. mento A. kl 1",
                     @"L. mento A. kl 2",
                     @"R. mento A. kl 10",
                     @"R. mento A. kl 11",
                     @"D. mento P. kl 6",
                     @"L. mento P. kl 4",
                     @"L. mento P. kl 5",
                     @"R. mento P. kl 7",
                     @"R. mento P. kl 8",
                     @"L. mento T. kl 3",
                     @"R. mento T. kl 9",
                     @"Compound",
                     @"Anterior asyncletism",
                     @"Posterior asyncletism",
                     @"Breech",
                     nil];
        
        longPositions = [NSArray arrayWithObjects: 
                         @"D.O.A. - lille fontanelle  kl 12",
                         @"L.O.A. - posterior fontanelle at 1",
                         @"L.O.A - posterior fontanelle at 2",
                         @"R.O.A - posterior fontanelle at 10",
                         @"R.O.A - posterior fontanelle at 11",
                         @"D.O.P. - posterior fontanelle at 6",
                         @"L.O.P.- posterior fontanelle at 4 ",
                         @"L.O.P. - posterior fontanelle at 5",
                         @"R.O.P. - posterior fontanelle at 7",
                         @"R.O.P. - posterior fontanelle at 8",
                         @"L.O.T.- posterior fontanelle at 3",
                         @"R.O.T - posterior fontanelle at 9",
                         @"D. sinciput A. - anterior fontanelle and frontal bones at 12",
                         @"L. sinciput A. - anterior fontanelle and frontal bones at  1",
                         @"L. sinciput A. - anterior fontanelle and frontal bones 2",
                         @"R. sinciput A.- anterior fontanelle and frontal bones at 10",
                         @"R. sinciput A. - anterior fontanelle and frontal bones at 11",
                         @"D. sinciput P. - anterior fontanelle and frontal bones at 6",
                         @"L. sinciput P. - anterior fontanelle and frontal bones at 4",
                         @"L. sinciput P. - anterior fontanelle and frontal bones at  5",
                         @"R. sinciput P. - anterior fontanelle and frontal bones at 7",
                         @"R. sinciput P. - anterior fontanelle and frontal bones at 8",
                         @"L. sinciput T. - anterior fontanelle and frontal bones at 3",
                         @"R. sinciput T. - anterior fontanelle and frontal bones at 9",
                         @"D. brow A. - anterior fontanelle and frontal bones at 12",
                         @"L. brow A. - anterior fontanelle at 1",
                         @"L. brow A. - anterior fontanelle at  2",
                         @"R. brow A. -anterior fontanelle at 10",
                         @"R. brow A. - anterior fontanelle at 11",
                         @"D. brow P. - anterior fontanelle at 6",
                         @"L. brow P. -anterior fontanelle at 4",
                         @"L. brow P. -anterior fontanelle at 5",
                         @"R. brow P. -anterior fontanelle at  7",
                         @"R. brow P. -anterior fontanelle at 8",
                         @"L. brow T. -anterior fontanelle at 3",
                         @"R. brow T. -anterior fontanelle at 9",
                         @"D. mento A. - mentum (chin) at 12",
                         @"L. mento A. - mentum (chin) at 1",
                         @"L. mento A. - mentum (chin) at 2",
                         @"R. mento A. -mentum (chin) at 10",
                         @"R. mento A. -mentum (chin) at 11",
                         @"D. mento P. -mentum (chin) at 6",
                         @"L. mento P. - mentum (chin) at 4",
                         @"L. mento P. - mentum (chin) at  5",
                         @"R. mento P. - mentum (chin) at 7",
                         @"R. mento P. - mentum (chin) at 8",
                         @"L. mento T. - mentum (chin) at  3",
                         @"R. mento T. - mentum (chin) at  9",
                         @"Compound",
                         @"Anterior asyncletism",
                         @"Posterior asyncletism",
                         @"Breech",
                         nil]; 

    }
    return self;
}

- (void)dealloc {
    // Should never be called, but just here for clarity really.
}

@end
