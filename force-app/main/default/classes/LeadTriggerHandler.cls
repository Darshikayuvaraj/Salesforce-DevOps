public class LeadTriggerHandler {
     public static void handleActivitiesAfterInsert(List<Lead> leadRecord)
     {
         List<Task> taskList=new List<Task>();
         for(Lead leadRec: leadRecord)
         {
             Task task=new Task();
             task.WhoId=leadRec.Id;
             task.Subject='Meeting';
             task.Description='This task is created upon new lead';
             task.Status='Not Started';
             task.OwnerId=leadRec.OwnerId;
             task.Priority='High';
             taskList.add(task);
             
         }
         if(!taskList.isEmpty())
         {
             insert taskList;
         }
     }
}