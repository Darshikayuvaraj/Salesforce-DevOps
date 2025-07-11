trigger LeadTrigger on Lead (before Update) {
      if(trigger.isUpdate && trigger.isBefore)
      {
          for(Lead leadRec: trigger.new)
          {
              if(leadrec.Industry=='Healthcare')
              {
                  leadRec.LeadSource='Purchased List';
                  leadRec.SICCode__c='1100';
                  leadRec.Primary__c='Yes';
                  
              }
          }
      }
}