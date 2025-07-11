public class caseDeleteTriggerHandler {
    public static void handleBeforeDeleteActivities(List<Case> oldRec)
    {
        Id currentUserProfileId= UserInfo.getProfileId();
        Id sysAdminId=[Select Id,Name From Profile Where Name='System Administrator'].Id;
        for(Case caseRec:oldRec)
        {
            if(sysAdminId!=currentUserProfileId)
            {
                caseRec.addError('Only System Admin Can Delete the Case Record');
            }
        }
        
    }

}