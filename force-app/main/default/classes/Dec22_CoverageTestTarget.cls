public class Dec22_CoverageTestTarget {

    public static String checkStatus(Integer value) {
        if (value > 100) {
            return 'HIGH';
        } else if (value > 50) {
            return 'MEDIUM';
        } else {
            return 'LOW';
        }
    }

    public static Integer calculateDiscount(Integer amount) {
        if (amount >= 1000) {
            return amount * 10 / 100;
        } else if (amount >= 500) {
            return amount * 5 / 100;
        }
        return 0;
    }

    public static String classifyAccount(Account acc) {
        if (acc.AnnualRevenue > 1000000) {
            return 'ENTERPRISE';
        } else if (acc.AnnualRevenue > 100000) {
            return 'BUSINESS';
        }
        return 'SMALL';
    }

    public static void updateAccount(Account acc) {
        if (acc.Id != null) {
            acc.Description = 'Coverage test completed';
            update acc;
        }
    }

    public static Boolean validateName(String name) {
        if (String.isBlank(name)) {
            return false;
        }
        return name.length() > 5;
    }
}