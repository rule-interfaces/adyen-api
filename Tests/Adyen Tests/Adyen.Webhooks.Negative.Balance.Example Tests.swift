import Adyen_Webhooks_Negative_Balance
import Testing

@Suite struct `Adyen.Webhooks.Negative.Balance.Example Tests` {}

extension `Adyen.Webhooks.Negative.Balance.Example Tests` {
    @Test
    func `the examples of Webhooks.Negative.Balance are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Negative.Balance.NegativeBalanceCompensationWarningNotificationRequest.self,
                ##"{"data":{"accountHolder":{"description":"Description for the account holder.","id":"AH00000000000000000001","reference":"YOUR_REFERENCE"},"amount":{"currency":"EUR","value":-145050},"balancePlatform":"YOUR_BALANCE_PLATFORM","creationDate":"2024-10-22T00:00:00+02:00","id":"BA00000000000000000001","liableBalanceAccountId":"BA11111111111111111111","negativeBalanceSince":"2024-10-19T00:33:13+02:00","scheduledCompensationAt":"2024-12-01T01:00:00+01:00"},"environment":"test","timestamp":"2024-10-22T00:00:00+02:00","type":"balancePlatform.negativeBalanceCompensationWarning.scheduled"}"##
            ),
            "Webhooks.Negative.Balance|post-balancePlatform.negativeBalanceCompensationWarning.scheduled-balancePlatform.negativeBalanceCompensationWarning.scheduled"
        )
    }
}
