public class contactRecordShareHandler {
    public static void handleAfterInsertActivities(List<Contact> newRec)
    {
        List<ContactShare> contactList=new List<ContactShare>();
        Id userid=[Select Id, Name from Group where Name='Contact Inovators'].Id;
        for(Contact con:newRec)
        {
            ContactShare conShare=new ContactShare();
            conShare.ContactId=con.Id;
            conShare.ContactAccessLevel='Edit';
            conShare.UserOrGroupId=userid;
            conShare.RowCause='Manual';
            contactList.add(conShare);
        }
        if(!contactList.isEmpty())
        {
            insert contactList;
        }
    }

}