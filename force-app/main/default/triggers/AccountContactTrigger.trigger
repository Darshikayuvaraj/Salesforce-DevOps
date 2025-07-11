trigger AccountContactTrigger on Account (after insert) {
    if(trigger.isAfter && trigger.isInsert)
    {
        accountContactHandler.handleAfterInsertActivities(trigger.new);
    }

}