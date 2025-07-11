public class OpportunityDeleteHandler {
    public static void handleAfterDeleteActivities(List<Opportunity> oldRec)
    {
        Set<Id> accountids=new Set<Id>();
        Map<Id,Id> oppvsacc=new Map<Id,Id>();
        Map<Id,Id> idvsownerid=new Map<Id,Id>();
            
        for(Opportunity oppRec:oldRec)
        {
           accountids.add(oppRec.AccountId);
           oppvsacc.put(oppRec.Id,oppRec.AccountId);
           
        }
        
        List<Account> acc=[Select Id,OwnerId from Account where Id In:accountids];
        for(Account accRec:acc)
        {
            idvsownerid.put(accRec.Id,accRec.OwnerId);
        }
        List<Task> taskList=new List<Task>();
        for(Opportunity opp:oldRec){
            Task task=new Task();
            task.Subject='Follow Up Task';
            task.Description='Reason for the deletion of opportunity';
            task.Priority='High';
            task.Status='Not Started';
            task.OwnerId=idvsownerid.get(oppvsacc.get(opp.id));
            taskList.add(task);
        }
        if(!taskList.isEmpty())
        {
            insert taskList;
        }
    }

}