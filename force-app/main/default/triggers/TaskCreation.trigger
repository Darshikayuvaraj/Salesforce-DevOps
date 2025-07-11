trigger TaskCreation on Task (before insert) {
        if(trigger.isInsert && trigger.isBefore)
        {
            for(Task taskRecord: trigger.new)
            {
                System.debug('Found the record');
                taskRecord.Priority='High';
            }
        }
}