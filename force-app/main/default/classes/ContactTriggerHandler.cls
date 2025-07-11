public class ContactTriggerHandler {
    public static void handleRecordBeforeInsert(List<Contact> newRec){
        for(Contact conRec:newRec)
        {
            if(conRec.AccountId==Null)
            {
                conRec.addError('Parent account must be entered in order to save the record');
            }
        }
    }

}