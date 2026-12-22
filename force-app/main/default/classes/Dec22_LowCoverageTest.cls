@IsTest
private class Dec22_LowCoverageTest {

    @IsTest
    static void testLowStatus() {
        String result =
            Dec22_CoverageTestTarget.checkStatus(10);

        System.assertEquals('LOW', result);
    }

    @IsTest
    static void testSmallDiscount() {
        Integer result =
            Dec22_CoverageTestTarget.calculateDiscount(100);

        System.assertEquals(0, result);
    }
}