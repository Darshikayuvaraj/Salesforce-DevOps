trigger OpportunityAddUserTrigger on Opportunity (after update) {
    if(trigger.isAfter && trigger.isUpdate)
    {
        opportunityAddUserHandler.handleAfterUpdateActivities(trigger.new,trigger.oldMap);
    }
    

}