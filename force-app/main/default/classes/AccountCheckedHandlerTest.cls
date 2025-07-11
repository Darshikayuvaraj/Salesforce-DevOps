@isTest
public class AccountCheckedHandlerTest {
   @isTest
    private static void handleBeforeInsertActivitiesTest(){
        Account acc=new Account();
        acc.Name='Test Account';
        acc.CopyBillingToShipping__c=true;
        acc.BillingCity='TestCity';
        acc.BillingCountry='TestCountry';
        acc.BillingState='TestState';
        acc.BillingStreet='TestStreet';
        acc.BillingPostalCode='12345';
        
        insert acc;
        
        Account updatedAcc=[SELECT ShippingCity FROM Account WHERE Id=: acc.Id];
        System.assertEquals(acc.BillingCity,updatedAcc.ShippingCity);
    }
}