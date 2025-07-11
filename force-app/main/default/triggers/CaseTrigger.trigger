trigger CaseTrigger on Case (Before Update) {
    if(trigger.isBefore && trigger.isUpdate)
    {
        CaseTriggerHandler.handleBeforeUpdate(trigger.new, trigger.oldMap);
    }

}