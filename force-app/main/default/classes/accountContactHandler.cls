public class accountContactHandler {
    public static void handleAfterInsertActivities(List<Account> newRec)
    {
        List<Contact> conList=new List<Contact>();
        for(Account acc:newRec)
        {
            Contact con=new Contact();
            con.LastName=acc.Name + 'Test';
            con.AccountId=acc.Id;
            con.Phone=acc.Phone;
            con.Title=acc.Description;
            conList.add(con);
         }
        if(!conList.isEmpty())
        {
            insert conList;
        }
    }
 }