public class AccountTriggerHandler {
    //Whenever an Account Record Name is changed
    //Update the Related Contacts Description to 'Account Name has been changed'.
    public static void handleBeforeUpdateRecord(List<Account> newRec,Map<Id,Account> oldMap){
        List<Id> accIdList=new List<Id>();
        for(Account accRec:newRec){
            if(oldMap.get(accRec.Id).Name!=accRec.Name){
                accIdList.add(accRec.Id);
            }
        }
        List<Account> accList=[SELECT Id,Name,(SELECT Id,AccountId,Description FROM Contacts) FROM Account WHERE Id IN:accIdList];
        List<Contact> conList=new List<Contact>();
        for(Account accRec:newRec){
          for(Account acc:accList){
             String oldMapId=oldMap.get(acc.Id).Name;
             for(Contact con:acc.Contacts){
                con.Description='The Account Name Has Been Changed From  '+oldMapId +' '+'to '+accRec.Name;
                conList.add(con);
            }
          }
        }
        if(!conList.isEmpty()){
            update conList;
        }
    }
    //Whenever an Account Record is updates as Active field is 'No'
    //Related Opportunity record stageName must update 'closed lost',if it is not Closed Won or Closed Lost.
    public static void handleAfterUpdateEvent(List<Account> newRec,Map<Id,Account> oldMap){
        Set<Id> accId=new Set<Id>();
        for(Account acc:newRec){
            if(acc.Active__c=='No' && acc.Active__c!=oldMap.get(acc.Id).Active__c){
                accId.add(acc.Id);
            }
        }
        List<Opportunity> oppList=new List<Opportunity>();
        List<Account> accList=[SELECT Id,Active__c,(SELECT Id,StageName FROM Opportunities) FROM Account WHERE Id IN:accId];
        for(Account accRec:accList){
            for(Opportunity opp:accRec.Opportunities){
                if(opp.StageName!='Closed Won' && opp.StageName!='Closed Lost'){
                    opp.StageName='Closed Lost';
                    oppList.add(opp);
                }
            }
        }
        if(!oppList.isEmpty()){
            update oppList;
        }
    }
    //Whenever an Account record is updated with new phone number
    //Add description field of displaying old number and new number.
    public static void handleBeforeUpdateActivity(List<Account> newRec,Map<Id,Account> oldMap){
        for(Account acc:newRec){
            if(acc.Phone!=oldMap.get(acc.Id).Phone){
                acc.Description='Phone is Updated! OldValue:'+oldMap.get(acc.Id).Phone+' '+'New Value:'+acc.Phone;
            }
        }
    }
    //Whenever an Acount record is Created with Contact Or/And Opportunity checkbox checked
    //Then the related Record for respected object must be created.
    public static void handleAfteInsert(List<Account> newRec){
        List<Contact> conList=new List<Contact>();
        List<Opportunity> oppList=new List<Opportunity>();
        for(Account acc:newRec){
            if(acc.Contact__c==true){
                Contact con=new Contact();
                con.AccountId=acc.Id;
                con.LastName=acc.Name+'Con Record';
                con.Phone=acc.Phone;
                con.Description='This is Account related contact';
                conList.add(con);
            }
            if(acc.Opportunity__c==true && acc.Active__c=='Yes'){
                Opportunity opp=new Opportunity();
                opp.AccountId=acc.Id;
                opp.Name=acc.Name+'Opp Record';
                opp.Description='This is Account related Opportunity';
                opp.CloseDate=date.today().addDays(5);
                opp.StageName='Prospecting';
                oppList.add(opp);
            }
        }
        if(!conList.isEmpty()){
            insert conList;
        }
        if(!oppList.isEmpty()){
            insert oppList;
        }
    }
    //Whenever an Account is created 
    //The related Contact Record Must be Updated with the Account's- Fax,Phone,BillingCity,BillingCountry,BillingState,BillingStreet details.
    public static void handleAfterUpdate(Map<Id,Account> newMap){
        List<Account> accList=[SELECT Id,Fax,Phone,BillingCity,BillingCountry,BillingState,BillingStreet,
                               (SELECT Id,Fax,Phone,MailingCity,MailingCountry,MailingState,MailingStreet FROM Contacts) 
                               FROM Account WHERE Id IN:newMap.keyset()];
        List<Contact> conList=new List<Contact>();
        if(!accList.isEmpty()){
            for(Account acc:accList){
                if(!acc.contacts.isEmpty()){
                    for(Contact con:acc.Contacts){
                        con.Phone=acc.Phone;
                        con.Fax=acc.Fax;
                        con.Id=acc.Id;
                        con.MailingCity=acc.BillingCity;
                        con.MailingCountry=acc.BillingCountry;
                        con.MailingState=acc.BillingState;
                        con.MailingStreet=acc.BillingStreet;
                        conList.add(con);
                    }
                }
            }
        }
        update conList;
    }
    //Whenever an Account is deleted
    //Prevent its related Contact From Deletion.
    public static void handleBeforeDeleteEvent(Map<Id,Account> oldMap){
        List<Contact> conList=[SELECT Id FROM Contact WHERE AccountId IN:oldMap.keyset()];
        if(!conList.isEmpty()){
            for(Contact con:conList){
                con.AccountId=null;
            }
        }
        update conList;   
    }
    //Whenever an Account Record is inserted 
    //Check for Duplicate Record.
    public static void handleBeforeInsertEvent(List<Account> newRec){
        for(Account acc:newRec){
            Integer count=[SELECT Count() FROM Account WHERE Name =:acc.Name];
            if(count>0){
                acc.addError('Duplicate Record Found');
            }
        }
    }
    //Whenever an Account Record is updated
    //check the existing record to avoid Duplicate Record.
    public static void handleBeforeUpdateEvent(List<Account> newRec,Map<Id,Account> oldMap){
        Set<String> newNames=new Set<String>();
        for(Account acc:newRec){
            Account oldRec=oldMap.get(acc.Id);
            if(acc.Name!=oldRec.Name){
                newNames.add(acc.Name);
            }
        }
        Set<String> existingNames=new Set<String>();
        List<Account> accList=[SELECT Name FROM Account WHERE Name IN:newNames];
        if(!newNames.isEmpty()){
            for(Account a:accList){
               existingNames.add(a.Name);
            }
        }
        for(Account accRec:newRec){
            Account oldRec=oldMap.get(accRec.Id);
            if(accRec.Name != oldRec.Name && existingNames.contains(accRec.Name)){
                accRec.addError('Duplicate Record Found');
            }
        }
    }
    //Whenever an Account is deleted check the active status field 
    //Is active is yes ,you are unable to delete the Account record
    public static void handleBeforeDelete(List<Account> oldRec){
        for(Account acc:oldRec){
            if(acc.Active__c=='Yes'){
                acc.addError('You cannot delete an active record');
            }
        }
    }
    //Whenever an Account is created with the respected Industry Fields their respected Annual revenue must be inserted.
    public static void handleBeforeInsert(List<Account> newRec){
        for(Account acc:newRec){
            if(acc.Industry!=null && acc.Industry=='Insurance'){
                acc.Rating='Hot';
            }
        }
        for(Account acc:newRec){
            if(acc.Industry=='Banking'){
                acc.AnnualRevenue=5000000;
            }
            else if(acc.Industry=='Finance'){
                acc.AnnualRevenue=4000000;
            }
            else if(acc.Industry=='Insurance'){
                acc.AnnualRevenue=3500000;
            }
            else if(acc.Industry=='Healthcare'){
                acc.AnnualRevenue=2500000;
            }
            else{
                acc.AnnualRevenue=5000000;
            }
        }
    }
    //Whenever an Account is updated with the respected Industry Fields their respected Annual revenue must be updated.
    public static void handleBeforeUpdate(List<Account> newRec,Map<Id,Account> oldMap){
        for(Account accNew:newRec){
            if(oldMap.get(accNew.Id).Industry!=accNew.Industry){
                if(accNew.Industry=='Banking'){
                    accNew.AnnualRevenue=5000000;
                }
                else if(accNew.Industry=='Finance'){
                    accNew.AnnualRevenue=4000000;
                }
                else if(accNew.Industry=='Insurance'){
                    accNew.AnnualRevenue=3500000;
                }
                else if(accNew.Industry=='Healthcare'){
                    accNew.AnnualRevenue=2500000;
                }
                else{
                    accNew.AnnualRevenue=5000000;
                }
            }
        }
    }
    //Whenever an Account is Created or Updated and if the industry field is either Banking or HealthCare 
    //Then the Rating Field Must be Updated to 'Hot'.
    public static void handleBeforeInsertOrUpdate(List<Account> newRec){
        for(Account acc:newRec){
            if(trigger.isInsert || trigger.isUpdate){
                if(acc.Industry=='Healthcare' || acc.Industry=='Banking'){
                acc.Rating='Hot';
              }
                else{
                    acc.Rating='Cold';
                }
           }  
       }
    }
    //Whenever an Account is Updated And if the Industry Field Value is Set to Agriculture Or Prospect 
    //Then the Account Ownership cannot be Changed.
    
    /*public static void handleBeforeUpdate(List<Account> newRec,Map<Id,Account> oldMap){
       for(Account accRec: newRec){
           if(accRec.Industry=='Agriculture' && accRec.Type=='Prospect'){
               if(oldMap.get(accRec.Id).Ownership != accRec.Ownership && accRec.Ownership=='Private'){
                   accRec.addError('Ownership cannot be changed');
               }
           }
       }
    }*/
}