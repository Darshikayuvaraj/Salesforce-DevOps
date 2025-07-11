trigger OppRecordTrigger on Opportunity (before Update) {
      if(trigger.isBefore && trigger.isUpdate)
      {
          OpportunityTriggerHandler1.handleActivitiesBeforeUpdate(trigger.new, trigger.oldMap);
      }
}