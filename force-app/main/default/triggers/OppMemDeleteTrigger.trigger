trigger OppMemDeleteTrigger on Opportunity (after Update) {
    if(trigger.isAfter && trigger.isUpdate)

    {
        oppMemDeleteTriggerHandler.handleAfterUpdateActivities(trigger.new);
    }

}