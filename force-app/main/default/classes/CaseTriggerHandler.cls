public class CaseTriggerHandler {
     public static void handleBeforeUpdate(List<Case> newRec,Map<Id,Case> oldRec)
     {
       Map<Id,Group> groupType1=new Map<Id,Group>([Select Id,Name from Group where Type='Regular' AND Name='Confidential 1 Group' ]);
       Map<Id,Group> groupType2=new Map<Id,Group>([Select Id,Name from Group where Type='Regular' AND Name='Confidential 2 Group']);
       Map<Id,Group> queueType1=new Map<Id,Group>([Select Id,Name from Group where Type='Queue' AND Name='Confidential 1 Queue']);
       Map<Id,Group> queueType2=new Map<Id,Group>([Select Id,Name from Group where Type='Queue' AND Name='Confidential 2 Queue']);
       
       
       List<GroupMember> userList1=new List<GroupMember>([Select UserOrGroupId from GroupMember where GroupId IN :groupType1.keySet()]);
       List<GroupMember> userList2=new List<GroupMember>([Select UserOrGroupId from GroupMember where GroupId IN :groupType2.keySet()]);
       
     
       List<Id> listofid1=new List<Id>();
       List<Id> listofid2=new List<Id>();
       for(GroupMember grp:userList1)
       {
            if(String.valueOf(grp.UserOrGroupId).startsWith('005'))  
            {
                listofid1.add(grp.UserOrGroupId);
            }
       }
              
       for(GroupMember grp:userList2)
       {
            if(String.valueOf(grp.UserOrGroupId).startsWith('005'))  
            {
                listofid2.add(grp.UserOrGroupId);
            }
        }
           
       List<User> listofuser1=new List<User>([Select Id from User where Id In :listofid1]);
       List<User> listofuser2=new List<User>([Select Id from User where Id In :listofid2]);
         
       for(Case caseRec:newRec)
       {
          Boolean flag=false;
          String S1=caseRec.OwnerId;
          if(caseRec.Type=='Confidential 1' && oldRec.get(caseRec.Id).OwnerId !=caseRec.OwnerId && S1.startsWith('005'))
          {
              for(User ids1:listofuser1)
                {
                    if(ids1.Id==caseRec.OwnerId)
                    {
                       
                        flag=true;
                        break;
                    }
                }
              if(!flag)
              {
                  caseRec.addError('Invalid User');
              }
             
          }
          else 
          {
              if(caseRec.Type=='Confidential 2' && oldRec.get(caseRec.Id).OwnerId !=caseRec.OwnerId && S1.startsWith('005'))
              {
                 for(User ids2:listofuser2)
                {
                    if(ids2.Id==caseRec.OwnerId)
                    {
                        
                        flag=true;
                        break;
                    }
                }
              if(!flag)
              {
                  caseRec.addError('Invalid User');
              }
             }
          }
           
          if(caseRec.Type=='Confidential 1' && oldRec.get(caseRec.Id).OwnerId !=caseRec.OwnerId  && S1.startsWith('00G'))
          {
              
             
                  if(!queueType1.containsKey(caseRec.OwnerId))
                  {
                      
                      caseRec.addError('Invalid Queue');
                  }
              
              
              
          }
           else
           {
               if(caseRec.Type=='Confidential 2' && oldRec.get(caseRec.Id).OwnerId !=caseRec.OwnerId && S1.startsWith('00G'))
               {
                  
                  if(!queueType2.containsKey(caseRec.OwnerId))
                  {
                     
                      caseRec.addError('Invalid Queue');
                  }
              
              
               }
           }
        }
    }
}