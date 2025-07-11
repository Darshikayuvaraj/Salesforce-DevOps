trigger ContactCreationTrigger on Contact (before insert) {
       if(trigger.isBefore && trigger.isInsert)
       {
           contactCreationTriggerHandler.handleBeforeInsertActivities(trigger.new);
       }
}