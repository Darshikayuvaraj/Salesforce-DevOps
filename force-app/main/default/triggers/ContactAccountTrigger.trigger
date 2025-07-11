trigger ContactAccountTrigger on Contact (after insert) {
    if(trigger.isAfter && trigger.isInsert)
    {
        contactAccountHandler.handleAfterInsertActivities(trigger.new);
    }

}