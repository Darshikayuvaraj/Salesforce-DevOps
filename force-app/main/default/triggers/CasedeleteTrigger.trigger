trigger CasedeleteTrigger on Case (before Delete) {

    if(trigger.isBefore && trigger.isDelete)
    {
        caseDeleteTriggerHandler.handleBeforeDeleteActivities(trigger.old);
    }
}