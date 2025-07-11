trigger OpportunityCreationTrigger on Opportunity (before insert) {
    if(trigger.isBefore && trigger.isInsert)
    {
        opportunityCreationHandler.handleBeforeInsertActivities(trigger.new);
    }

}