public class opportunityAddUserhandler {
    public static void handleAfterUpdateActivities(List<Opportunity> newRec,Map<Id,Opportunity> oldMap)
    {
        List<OpportunityTeamMember> OppList=new List<OpportunityTeamMember>();
        List<User> userid=[Select Id,Name from User where isActive=true AND UserRole.Name='Opportunists'];
       
        for(Opportunity opp:newRec)
        {
            if(opp.StageName=='Needs Analysis' && opp.StageName!=oldMap.get(opp.Id).StageName)
            {
                for(User ids:userid)
                {
                    OpportunityTeamMember oppMem=new OpportunityTeamMember();
                    oppMem.OpportunityId=opp.Id;
                    oppMem.OpportunityAccessLevel='Edit';
                    oppMem.UserId=ids.id;
                    OppList.add(oppMem);
                 }
                
            }
                
         }
        if(!OppList.isEmpty())
        {
            insert OppList;
        }
        
        
    }

}