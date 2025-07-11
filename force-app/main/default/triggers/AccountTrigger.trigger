trigger AccountTrigger on Account (before Update,before insert,before delete,after insert,after update) {
    if(trigger.isAfter && trigger.isInsert){
        AccountTriggerHandler.handleAfteInsert(trigger.new);
    }
    if(trigger.isBefore && trigger.isUpdate){
        AccountTriggerHandler.handleBeforeUpdate(trigger.new,trigger.oldMap);
        AccountTriggerHandler.handleBeforeUpdateEvent(trigger.new,trigger.oldMap);
        AccountTriggerhandler.handleBeforeUpdateActivity(trigger.new,trigger.oldMap);
        AccountTriggerHandler.handleBeforeInsertOrUpdate(trigger.new);
        AccountTriggerHandler.handleBeforeUpdateRecord(trigger.new,trigger.oldMap);
    }
    if(trigger.isBefore && trigger.isInsert){
        AccountTriggerHandler.handleBeforeInsertOrUpdate(trigger.new);
        AccountTriggerHandler.handleBeforeInsert(trigger.new);
        AccountTriggerHandler.handleBeforeInsertEvent(trigger.new);
    }
    if(trigger.isBefore && trigger.isDelete){
        AccountTriggerHandler.handleBeforeDelete(trigger.old);
        AccountTriggerHandler.handleBeforeDeleteEvent(trigger.oldMap);
    }
    if(trigger.isAfter && trigger.isUpdate){
        /*AccountTriggerHandler.handleAfterUpdate(trigger.newMap);*/
        AccountTriggerHandler.handleAfterUpdateEvent(trigger.new,trigger.oldMap);
    }
}