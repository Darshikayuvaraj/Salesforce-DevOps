trigger OppTrigger on Opportunity (after Update) {
    if(trigger.isAfter && trigger.isUpdate)
    {
        OpportunityTriggerHandler.handleActivitiesAfterUpdate(trigger.new);
    }
       
}