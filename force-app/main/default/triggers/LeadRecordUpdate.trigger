trigger LeadRecordUpdate on Lead (after Insert) {
        if(trigger.isInsert && trigger.isAfter)
        {
            LeadTriggerHandler.handleActivitiesAfterInsert(trigger.new);
        }
}