public class OpportunityTriggerHandler {
     
  
    public static void handleActivitiesAfterUpdate(List<Opportunity> newRec){
        List<Task> tasklist=new List<Task>();
        
        for(Opportunity opp:newRec)
        {
          if(opp.StageName=='Closed Won')
          {
            Task task=new task();
            task.Priority='High';
            task.OwnerId=opp.OwnerId;
            task.Description='Please Split the Revenue Among the team members';
            task.Status='Not Started';
            task.WhatId=opp.Id;
            task.Subject='Split Revenue';
            tasklist.add(task);
          }
        }
        
        if(!tasklist.isEmpty())
        {
            insert tasklist;
        }
        
    }
}