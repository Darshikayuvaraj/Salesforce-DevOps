trigger AccountCreationTrigger on Account (before insert) {
    if(trigger.isBefore && trigger.isInsert)
    {
        accountCreationHandler.handleBeforeInsertActivities(trigger.new);
    }

}