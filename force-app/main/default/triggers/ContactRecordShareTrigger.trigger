trigger ContactRecordShareTrigger on Contact (after insert) {
    if(trigger.isAfter && trigger.isInsert)
    {
        contactRecordShareHandler.handleAfterInsertActivities(trigger.new);
    }

}