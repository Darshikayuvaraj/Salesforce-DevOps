public class accountCreationHandler {
    public static void handleBeforeInsertActivities(List<Account> newRec)
    {
        for(Account acc:newRec)
        {
            if(acc.Industry=='Media' || acc.Industry=='Energy')
            {
                acc.Rating='Hot';
            }
        }
    }

}