public class oppMemDeleteTriggerHandler {
    
    public static void handleAfterUpdateActivities(List<Opportunity> newRec)
    {
        List<Id> listofids=new List<Id>();
        for(Opportunity oppRec:newRec)
        {
            listofids.add(oppRec.id);
        }
        List<OpportunityTeamMember> oppMem=[Select OpportunityId from OpportunityTeamMember where OpportunityId IN: listofids];
        List<OpportunityTeamMember> deleteIds=new List<OpportunityTeamMember>();
        for(Opportunity opp:newRec)
        {
            if(opp.StageName=='Closed Lost')
            {
                for(OpportunityTeamMember oppTeamMem:oppMem)
                {
                    if(oppTeamMem.OpportunityId==opp.Id)
                    {
                        deleteIds.add(oppTeamMem);
                    }
                }
            }
                
        }
        if(!deleteIds.isEmpty())
        {
            delete deleteIds;
        }
        
    }

}