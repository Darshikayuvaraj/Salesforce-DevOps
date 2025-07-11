public class OpportunityTriggerHandler1 {
    public static void handleActivitiesBeforeUpdate(List<Opportunity> newRec,Map<Id,Opportunity> oldRec){
        
        for(Opportunity newOpp:newRec)
        {
            //oldmap compare the record id so that it iterates all the opportunity old records
            if(oldRec.get(newOpp.Id).StageName!=newOpp.StageName)
            {
                newOpp.Amount=newOpp.Probability*newOpp.ExpectedRevenue;
            }
        }
    }
}