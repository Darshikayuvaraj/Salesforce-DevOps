trigger CaseCreation on Case (before insert) {
       if(trigger.isBefore && trigger.isInsert)
       {
          for(Case caseRec: trigger.new)
          {
              if(caseRec.Origin=='Phone')
              {
                  caseRec.Priority='High';
              }
              else
              {
                  caseRec.Priority='Low';
              }
          }
       }
}