public class AccountUpdateHandler {
    public static void handleActivitiesBeforeUpdate(List<Account> newRec,Map<Id,Account> oldMap){
        Map<Id,String> accUpdateToCon= new Map<Id,String>();
        for(Account accRec:newRec)
        {
            if(oldMap.get(accRec.id).Website != accRec.Website)
            {
               accUpdateToCon.put(accRec.Id,accRec.Website);
            }
            if(accUpdateToCon.keyset().size()>0)
            {
                List<Contact> conToUpdate =new List<Contact>();
                List<Contact> conList=[Select Id,FirstName,AccountId,Website__c From Contact Where AccountId IN :accUpdateToCon.keyset()];
                for(Contact conRec:conList)
                {
                    conRec.Website__c=accUpdateToCon.get(conRec.AccountId);
                    conToUpdate.add(conRec);
                }
                
                if(conToUpdate.size()>0)
               {
                    update conToUpdate;
               }
         }
            
            
                        
        }
       
       
        
    }

}