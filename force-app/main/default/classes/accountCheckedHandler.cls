public class accountCheckedHandler {
    public static void handleBeforeInsertActivities(List<Account> newRec)
    {
        for(Account acc:newRec)
        {
            if(acc.CopyBillingToShipping__c =true)
            {
                acc.ShippingCity=acc.BillingCity;
                acc.ShippingCountry=acc.BillingCountry;
                acc.ShippingGeocodeAccuracy=acc.BillingGeocodeAccuracy;
                acc.ShippingPostalCode=acc.BillingPostalCode;
                acc.ShippingState=acc.BillingState;
                acc.ShippingStreet=acc.BillingStreet;
            }
        }
    }

}