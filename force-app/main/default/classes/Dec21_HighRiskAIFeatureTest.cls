public with sharing class Dec21_HighRiskAIFeatureTest {

    // Issue 1: Potential SOQL injection
    public static List<Account> unsafeSearch(String nameFilter) {
        String query = 'SELECT Id, Name, Industry FROM Account WHERE Name LIKE \'%'
            + nameFilter + '%\'';

        return Database.query(query);
    }

    // Issue 2: SOQL query inside a loop
    public static List<Account> queryAccountsInLoop(List<Id> accountIds) {
        List<Account> results = new List<Account>();

        for (Id accountId : accountIds) {
            results.addAll([
                SELECT Id, Name, Industry
                FROM Account
                WHERE Id = :accountId
            ]);
        }

        return results;
    }

    // Issue 3: Missing explicit field-level security enforcement
    public static List<Account> getAccountDetails() {
        return [
            SELECT Id, Name, Industry, AnnualRevenue
            FROM Account
            LIMIT 100
        ];
    }

    // Issue 4: Hardcoded Salesforce record ID
    public static Account getSpecificAccount() {
        return [
            SELECT Id, Name
            FROM Account
            WHERE Id = '001000000000001AAA'
            LIMIT 1
        ];
    }

    // Issue 5: DML operation inside a loop
    public static void updateAccounts(List<Account> accounts) {
        for (Account accountRecord : accounts) {
            update accountRecord;
        }
    }
}