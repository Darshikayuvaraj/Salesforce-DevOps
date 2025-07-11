public class taskContactHandler {
    public static void handleAfterInsertActivities(List<Task> newRec)
    {
        Map<Id,Integer> conCountMap=new Map<Id,Integer>();
        for(Task task:newRec)
        {
            if(String.valueOf(task.WhoId).startsWith('003'))
            {
                if(conCountMap.containsKey(task.WhoId))
                {
                    Integer count=conCountMap.get(task.WhoId)+1;
                    conCountMap.put(task.WhoId,count);
                }
                else
                {
                    concountMap.put(task.WhoId,1);
                }
            }
        }
        List<Contact> conListUpdate=new List<Contact>();
        List<Contact> conList=[Select Id,No_Of_Tasks_Associated__c From Contact Where Id In:conCountMap.keyset()];
        for(Contact con:conList)
        {
            if(con.No_Of_Tasks_Associated__c!=Null)
            {
                con.No_Of_Tasks_Associated__c=con.No_Of_Tasks_Associated__c+ conCountMap.get(con.Id);
            }
            else
            {
                con.No_Of_Tasks_Associated__c=conCountMap.get(con.Id);
            }
            conListUpdate.add(con);
        }
        if(!conListUpdate.isEmpty())
        {
            update conListUpdate;
        }
    }

}