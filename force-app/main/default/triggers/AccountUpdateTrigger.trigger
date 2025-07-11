trigger AccountUpdateTrigger on Account (before Update) {
    if(trigger.isBefore && trigger.isUpdate)
    {
        AccountUpdateHandler.handleActivitiesBeforeUpdate(trigger.new,trigger.oldMap);
    }

}