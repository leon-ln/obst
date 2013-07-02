//
//  LLQuizHandler.m
//  Obstquiz
//
//  Created by Leon Ljunggren on 2013-02-13.
//  Copyright (c) 2013 Leon Ljunggren. All rights reserved.
//

#import "LLQuiz.h"
#import "LLQuizHandler.h"
#import "LLQuizState.h"
#import "LLCommunicationHandler.h"
#import "LLSqlHandler.h"
#import "LLQuizAvailable.h"
#import "LLUtil.h"
#import "LLNoteHandler.h"

@interface LLQuizHandler()
{
    NSMutableArray *loadedQuizes;
    NSMutableArray *availableQuizzes;
}

@end

@implementation LLQuizHandler

@synthesize currentQuiz = _currentQuiz;

-(int)numQuizzes
{
    return [loadedQuizes count];
}

-(NSString*)quizNameForIndex:(unsigned int)index
{
    assert(index < [loadedQuizes count]);
    
    LLQuiz *quiz = [loadedQuizes objectAtIndex:index];
    
    return [NSString stringWithFormat:@"Quiz %i - %i/%i", index + 1, [quiz score], [quiz numQuestions]];
}

-(BOOL)isCompletedForIndex:(unsigned int)index
{
    assert(index < [loadedQuizes count]);
    
    LLQuiz *quiz = [loadedQuizes objectAtIndex:index];
    
    return [quiz isCompleted];
}

-(void)setCurrentQuizByIndex:(unsigned int)index
{
    assert(index < [loadedQuizes count]);
    
    _currentQuiz = [loadedQuizes objectAtIndex:index];
    
    NSLog(@"Current quiz: %i", self.currentQuiz.quizId);
}

-(int)currentQuizId
{
    return [self.currentQuiz quizId];
}

-(void)addQuizWithId:(int)newQuizId
{
    NSString *userGuid = [[LLCommunicationHandler shared] currentUserGuid];
    
    if(newQuizId > 0)
    {
        int64_t now = [LLUtil getCurrentTimeInMilliseconds];
        
        LLQuizAvailable *av = [[LLQuizAvailable alloc] initWithQuizId:newQuizId userGuid:userGuid dateavailable:now synced:0];
        
        [[LLSqlHandler shared] saveQuizAvailable:av];
        
        [[LLCommunicationHandler shared] pushSync];
        
        [availableQuizzes addObject:av];
        
        [loadedQuizes addObject:[[LLQuiz alloc] initWithId:[av quizId] userGuid:userGuid]];
        
        [LLNoteHandler schedlueNotifications];
    }
    else
    {
        NSLog(@"Got a bad new quiz id: %i",newQuizId);
    }
}


-(int)daysSinceDate:(NSDate*)date
{
    NSDate *now = [NSDate date];
    NSCalendar *gregorianCalendar = [[NSCalendar alloc] initWithCalendarIdentifier:NSGregorianCalendar];
    NSDateComponents *components = [gregorianCalendar components:NSDayCalendarUnit
                                                        fromDate:date
                                                          toDate:now
                                                         options:0];
    
    return [components day];
}

-(int64_t)findLatestQuiz
{
    int64_t latest = 0;
    
    for (LLQuizAvailable *av in availableQuizzes) {
        if([av dateavailable] > latest)
        {
            latest = [av dateavailable];
        }
    }
    
    return (latest/1000);
}

-(int)getNewQuizId
{
    NSString *userGuid = [[LLCommunicationHandler shared] currentUserGuid];
    
    int newQuizId = [[LLSqlHandler shared] getNextQuizId:userGuid];
    
    return newQuizId;
}

-(BOOL)updateQuizzes
{
    NSDate *added;
    
    if([availableQuizzes count] == 0)
    {
        NSLog(@"No quizes, see how many we should add");
        
        int64_t startdate = [[LLSqlHandler shared] getStartdate];
        
        if(startdate > 0)
        {
            added = [NSDate dateWithTimeIntervalSince1970:(startdate/1000)];
        }
        else
        {
            NSLog(@"Start date is null, using today as date");
            added = [NSDate date];
        }
    }
    else
    {
        int64_t lastAdded = [self findLatestQuiz];
        
        added = [NSDate dateWithTimeIntervalSince1970:lastAdded];

    }
    
    NSLog(@"Quizzes available: %@", availableQuizzes);
    
    
    NSDate *shouldHaveBeenAddedAt = [LLNoteHandler getAddDateForDate:added];//[self getAddDateForDate:added];
    
    NSLog(@"Added on: %@", added);
    NSLog(@"Should have: %@", shouldHaveBeenAddedAt);
    NSLog(@"Now: %@", [NSDate date]);
    
    int daysSinceLast = [self daysSinceDate:shouldHaveBeenAddedAt];
    
    NSLog(@"Days since last: %i", daysSinceLast);
    
    daysSinceLast -= 7;
    
    BOOL first = YES;
    
    while (daysSinceLast >= 0)
    {
        NSLog(@"Adding quiz due to: %i", daysSinceLast);
        
        int quizId = [self getNewQuizId];
        
        // If the quiz id is invalid, sync data and try again
        if(first && quizId < 1)
        {
            [[LLCommunicationHandler shared] syncData];
            
            quizId = [self getNewQuizId];
            
            if(quizId < 1)
            {
                // There's no valid quiz id to get, return failour
                return NO;
            }
        }
        
        [self addQuizWithId:quizId];
        
        daysSinceLast -= 7;
        
        first = NO;
    }
    
    return YES;
}

+ (id)shared
{
    static LLQuizHandler *sharedSH = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedSH = [[self alloc] init];
    });
    return sharedSH;
}

- (id)init
{
    if (self = [super init])
    {
        loadedQuizes = [[NSMutableArray alloc] init];
        
        NSString *userGuid = [[LLCommunicationHandler shared] currentUserGuid];
        
        availableQuizzes = [[LLSqlHandler shared] getAvailableQuizzesForUserGuid:userGuid];

        NSLog(@"Quizzes available at init: %@", availableQuizzes);
        
        for (LLQuizAvailable *quiz in availableQuizzes)
        {
            [loadedQuizes addObject:[[LLQuiz alloc] initWithId:[quiz quizId] userGuid:userGuid]];
        }
    }
    return self;
}

@end
