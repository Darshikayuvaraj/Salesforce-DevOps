public class AccountRelatedRecordHandler {
    public static void handleAfterInsertActivities(List<Account> newRec){
        List<Contact> conList=new List<Contact>();
        for(Account acc:newRec)
        {
            if(acc.Create_N_Contact_Fields__c!=null)
            {
                for(Integer i=1;i<=acc.Create_N_Contact_Fields__c;i++)
                {
                    Contact con=new Contact();
                    con.LastName=acc.Name+i;
                    con.AccountId=acc.Id;
                    conList.add(con);
                }
            }
            
        }
        if(!conList.isEmpty()){
            insert conList;
        }
        
    }

}