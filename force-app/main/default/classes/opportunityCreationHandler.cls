public class opportunityCreationHandler {
    public static void handleBeforeInsertActivities(List<Opportunity> newRec)
    {
        for(Opportunity opp:newRec)
        {
            if(opp.Amount>=100000 && opp.Amount<=500000)
            {
                opp.Description='Hot Opportunity';
            }
        }
    }

}