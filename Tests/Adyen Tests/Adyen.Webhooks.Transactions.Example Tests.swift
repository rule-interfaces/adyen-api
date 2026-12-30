import Adyen_Webhooks_Transactions
import Testing

@Suite struct `Adyen.Webhooks.Transactions.Example Tests` {}

extension `Adyen.Webhooks.Transactions.Example Tests` {
    @Test
    func `the examples of Webhooks.Transactions are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Transactions.TransactionNotificationRequestV4.self,
                ##"{"data":{"accountHolder":{"description":"Your description of the account holder","id":"AH00000000000000000000001","reference":"Your reference for the account holder"},"amount":{"currency":"EUR","value":-10000},"balanceAccount":{"description":"Your description of the balance account from where the amount is debited.","id":"BA00000000000000000000001"},"balancePlatform":"YOUR_BALANCE_PLATFORM","bookingDate":"2023-08-11T16:31:02+02:00","creationDate":"2023-08-11T16:19:35+02:00","description":"Your description of the transfer","id":"EVJN00000000000000000000000003EUR","referenceForBeneficiary":"Your reference sent to the beneficiary of the transfer","status":"booked","transfer":{"categoryData":{"priority":"regular","type":"bank"},"id":"3JNC3O5ZVFLLGV4B","reference":" Your internal reference for the transfer"},"valueDate":"2023-08-11T16:19:35+02:00"},"environment":"test","timestamp":"2023-08-11T16:16:35+02:00","type":"balancePlatform.transaction.created"}"##
            ),
            "Webhooks.Transactions|post-balancePlatform.transaction.created-01.balancePlatform-transaction-created-payout-ti"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Transactions.TransactionNotificationRequestV4.self,
                ##"{"data":{"accountHolder":{"description":"Your description of the account holder","id":"AH00000000000000000000001","reference":"Your reference for the account holder"},"amount":{"currency":"EUR","value":10000},"balanceAccount":{"description":"Your description of the balance account from where the amount is debited.","id":"BA00000000000000000000001"},"balancePlatform":"YOUR_BALANCE_PLATFORM","bookingDate":"2023-08-11T16:31:02+02:00","creationDate":"2023-08-11T16:19:35+02:00","description":"The sender's of the transfer","id":"EVJN00000000000000000000000003EUR","referenceForBeneficiary":"The sender's reference sent to the beneficiary of the transfer","status":"booked","transfer":{"categoryData":{"type":"internal"},"id":"48TYZO5ZVURJ2FCW","reference":" Your internal reference for the transfer"},"valueDate":"2023-08-11T16:19:35+02:00"},"environment":"test","timestamp":"2023-08-11T16:16:35+02:00","type":"balancePlatform.transaction.created"}"##
            ),
            "Webhooks.Transactions|post-balancePlatform.transaction.created-02.balancePlatform-transaction-created-internal-incoming"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Transactions.TransactionNotificationRequestV4.self,
                ##"{"data":{"accountHolder":{"description":"Your description of the account holder","id":"AH00000000000000000000001","reference":"Your reference for the account holder"},"amount":{"currency":"EUR","value":-10000},"balanceAccount":{"description":"Your description of the balance account from where the amount is debited.","id":"BA00000000000000000000001"},"balancePlatform":"YOUR_BALANCE_PLATFORM","bookingDate":"2023-08-11T16:31:02+02:00","creationDate":"2023-08-11T16:19:35+02:00","description":"Your description of the transfer","id":"EVJN00000000000000000000000003EUR","paymentInstrument":{"description":"Your description of the payment instrument","id":"PI00000000000000000000001"},"referenceForBeneficiary":"Your reference sent to the beneficiary of the transfer","status":"booked","transfer":{"categoryData":{"priority":"regular","type":"bank"},"id":"3JNC3O5ZVFLLGV4B","reference":" Your internal reference for the transfer"},"valueDate":"2023-08-11T16:19:35+02:00"},"environment":"test","timestamp":"2023-08-11T16:16:35+02:00","type":"balancePlatform.transaction.created"}"##
            ),
            "Webhooks.Transactions|post-balancePlatform.transaction.created-03.balancePlatform-transaction-created-outgoing-business-account"
        )
    }
}
