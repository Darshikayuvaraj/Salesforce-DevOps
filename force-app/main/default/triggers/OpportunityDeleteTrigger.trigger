trigger OpportunityDeleteTrigger on Opportunity (after delete) {
    if(trigger.isAfter && trigger.isDelete)
    {
        OpportunityDeleteHandler.handleAfterDeleteActivities(trigger.old);
    }

}