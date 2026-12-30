import Adyen_Webhooks_Balance
import Testing

@Suite struct `Adyen.Webhooks.Balance.Example Tests` {}

extension `Adyen.Webhooks.Balance.Example Tests` {
    @Test
    func `the examples of Webhooks.Balance are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Balance.ReleasedBlockedBalanceNotificationRequest.self,
                ##"{"data":{"accountHolder":{"description":"Account holder for retail operations","id":"AH00000000000000000001","reference":"Store_001"},"amount":{"currency":"EUR","value":25000},"balanceAccount":{"description":"Main operating account","id":"BA00000000000000000001","reference":"OP_ACCT_MAIN"},"balancePlatform":"YOUR_BALANCE_PLATFORM","batchReference":"BATCH_REF_20250925","blockedBalanceAfter":{"currency":"EUR","value":-75000},"blockedBalanceBefore":{"currency":"EUR","value":-100000},"creationDate":"2025-09-25T14:30:00Z","valueDate":"2025-09-25T14:35:00Z"},"environment":"test","timestamp":"2025-09-25T14:35:00Z","type":"balancePlatform.balanceAccount.balance.block.released"}"##
            ),
            "Webhooks.Balance|released-block-balance"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Balance.BalancePlatformNotificationResponse.self,
                ##"{"notificationResponse":"[accepted]"}"##
            ),
            "Webhooks.Balance|released-block-balance"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Balance.BalanceAccountBalanceNotificationRequest.self,
                ##"{"data":{"balanceAccountId":"BA00000000000000000000000001","balancePlatform":"YOUR_BALANCE_PLATFORM","balances":{"available":499900,"balance":470000,"pending":350000,"reserved":120000},"creationDate":"2025-01-19T13:37:38+02:00","currency":"USD","settingIds":["BWHS00000000000000000000000001","BWHS00000000000000000000000002"]},"environment":"test","type":"balancePlatform.balanceAccount.balance.updated"}"##
            ),
            "Webhooks.Balance|balance-updated"
        )
    }
}
