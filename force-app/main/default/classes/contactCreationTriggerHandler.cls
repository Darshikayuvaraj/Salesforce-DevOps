public class contactCreationTriggerHandler {
    public static void handleBeforeInsertActivities(List<Contact> newRec)
    {
        List<Contact> conList=[Select Id, LastName, Phone, Email from Contact];
        for(Contact con:newRec)
        {
            for(Contact existingCon:conList)
            {
                if(con.LastName==existingCon.LastName && con.Email==existingCon.Email && con.Phone==existingCon.Phone)
               {
                   con.addError('Duplicate LastName,Email,Phone is found');
               }
            }
        }
    }
}