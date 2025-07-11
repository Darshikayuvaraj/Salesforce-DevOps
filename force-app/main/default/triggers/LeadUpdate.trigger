trigger LeadUpdate on Lead (before Update) {
     if(Trigger.isBefore && Trigger.isUpdate)
     {
         for(Lead leadRecord: Trigger.new)
         {
             leadRecord.Status ='Working-Contacted';
         }
     }
}