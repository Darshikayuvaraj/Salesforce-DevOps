public class LeadTriggerHandler1 {
    public static void handleBeforeDeleteActivities(List<Lead> newRec){
        for(Lead leadRec: newRec)
        {
            if(leadRec.Status=='Working-Contacted')
            {
                leadRec.addError('You are not able to delete the working lead');
            }
        }
    }

}