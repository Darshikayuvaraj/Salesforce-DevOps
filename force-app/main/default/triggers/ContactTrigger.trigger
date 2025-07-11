trigger ContactTrigger on Contact (before insert) {
      if(trigger.isInsert && trigger.isBefore)
      {
          ContactTriggerHandler.handleRecordBeforeInsert(trigger.new);
      }
}