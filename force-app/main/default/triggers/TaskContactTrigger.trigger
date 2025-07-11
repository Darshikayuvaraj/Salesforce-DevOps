trigger TaskContactTrigger on Task (after insert) {
    if(trigger.isAfter && trigger.isInsert)
    {
        taskContactHandler.handleAfterInsertActivities(trigger.new);
    }
         
}