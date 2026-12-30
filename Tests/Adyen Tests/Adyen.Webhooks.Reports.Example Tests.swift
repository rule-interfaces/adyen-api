import Adyen_Webhooks_Reports
import Testing

@Suite struct `Adyen.Webhooks.Reports.Example Tests` {}

extension `Adyen.Webhooks.Reports.Example Tests` {
    @Test
    func `the examples of Webhooks.Reports are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Reports.ReportNotificationRequest.self,
                ##"{"data":{"balancePlatform":"YOUR_BALANCE_PLATFORM","creationDate":"2024-07-02T02:01:08+02:00","downloadUrl":"https://balanceplatform-test.adyen.com/balanceplatform/.../.../.../balanceplatform_accounting_report_2024_07_01.csv","fileName":"balanceplatform_accounting_report_2024_07_01.csv","id":"balanceplatform_accounting_report_2024_07_01.csv","reportType":"balanceplatform_accounting_report"},"environment":"test","timestamp":"2024-07-02T02:01:05+02:00","type":"balancePlatform.report.created"}"##
            ),
            "Webhooks.Reports|post-balancePlatform.report.created-balancePlatform.report.created"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Reports.BalancePlatformNotificationResponse.self,
                ##"{"notificationResponse":"[accepted]"}"##
            ),
            "Webhooks.Reports|WebhookAck"
        )
    }
}
