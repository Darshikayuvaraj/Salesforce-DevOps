trigger AccountCheckedTrigger on Account (before insert) {
    if(trigger.isBefore && trigger.isInsert)
    {
        accountCheckedHandler.handleBeforeInsertActivities(trigger.new);
    }

}