import Adyen_Webhooks_Payments
import Testing

@Suite struct `Adyen.Webhooks.Payments.Example Tests` {}

extension `Adyen.Webhooks.Payments.Example Tests` {
    @Test
    func `the examples of Webhooks.Payments are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Payments.IncomingTransferNotificationRequest.self,
                ##"{"data":{"accountHolder":{"description":"S. Eller","id":"AH32272223222B5BBXP2Z8ZWS"},"amount":{"currency":"EUR","value":15000},"balanceAccount":{"description":"S. Eller - Main account","id":"BA32272223222B5BQ3KWP86MW"},"balancePlatform":"YOUR_BALANCE_PLATFORM","counterparty":{"balanceAccountId":"BA00000000000000000000001"},"creationDate":"2021-05-03T15:20:14+02:00","id":"IZL6685QQEBKFOOY","modification":{"amount":{"currency":"EUR","value":15000},"type":"PendingIncomingTransfer"},"originalAmount":{"currency":"EUR","value":15000},"paymentId":"IZL6685QQEBKFON0","status":"PendingIncomingTransfer"},"environment":"test","timestamp":"2021-05-03T15:16:14+02:00","type":"balancePlatform.incomingTransfer.created"}"##
            ),
            "Webhooks.Payments|post-balancePlatform.incomingTransfer.created-balancePlatform-incomingTransfer-created"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Payments.IncomingTransferNotificationRequest.self,
                ##"{"data":{"accountHolder":{"description":"Liable account holder","id":"AH32272223222B5BBXP2Z8ZWS"},"amount":{"currency":"EUR","value":1500},"balanceAccount":{"description":"second-account","id":"BA32272223222B5BQ3KWP86MW"},"balancePlatform":"YOUR_BALANCE_PLATFORM","counterparty":{"balanceAccountId":"BA00000000000000000000001"},"creationDate":"2021-05-03T15:20:14+02:00","id":"IZL6685QQEBKFOOY","modification":{"amount":{"currency":"EUR","value":1500},"type":"IncomingTransfer"},"originalAmount":{"currency":"EUR","value":1500},"paymentId":"IZL6685QQEBKFON0","status":"IncomingTransfer"},"environment":"test","timestamp":"2021-05-03T15:16:14+02:00","type":"balancePlatform.incomingTransfer.updated"}"##
            ),
            "Webhooks.Payments|post-balancePlatform.incomingTransfer.updated-balancePlatform-incomingTransfer-updated"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Payments.OutgoingTransferNotificationRequest.self,
                ##"{"data":{"accountHolder":{"description":"S. Eller - Staff 123","id":"AH32272223222B5CZW6QZ2V34"},"amount":{"currency":"EUR","value":-1500},"balanceAccount":{"description":"My Balance Account","id":"BA3227C223222B5B9SCR82TMV"},"balancePlatform":"YOUR_BALANCE_PLATFORM","counterparty":{"balanceAccountId":"BA00000000000000000000001"},"creationDate":"2021-05-03T15:20:06+02:00","id":"1W1UG35QQEBJLHZ8","modification":{"amount":{"currency":"EUR","value":-1500},"type":"OutgoingTransfer"},"originalAmount":{"currency":"EUR","value":-1500},"paymentId":"1W1UG35QQEBJLHZ8","status":"OutgoingTransfer","valueDate":"2021-08-10T14:57:01+02:00"},"environment":"test","timestamp":"2021-05-03T15:16:14+02:00","type":"balancePlatform.outgoingTransfer.created"}"##
            ),
            "Webhooks.Payments|post-balancePlatform.outgoingTransfer.created-balancePlatform-outgoingTransfer-created"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Payments.OutgoingTransferNotificationRequest.self,
                ##"{"data":{"accountHolder":{"description":"S. Eller - Staff 123","id":"AH32272223222B5CZW6QZ2V34"},"amount":{"currency":"EUR","value":-1500},"balanceAccount":{"description":"My Balance Account","id":"BA3227C223222B5B9SCR82TMV"},"balancePlatform":"YOUR_BALANCE_PLATFORM","counterparty":{"balanceAccountId":"BA00000000000000000000001"},"creationDate":"2021-05-03T15:20:06+02:00","id":"1W1UG35QQEBJLHZ8","modification":{"amount":{"currency":"EUR","value":-1500},"type":"OutgoingTransfer"},"originalAmount":{"currency":"EUR","value":-1500},"paymentId":"1W1UG35QQEBJLHZ8","status":"TransferFailed","valueDate":"2021-08-10T14:57:01+02:00"},"environment":"test","timestamp":"2021-05-03T15:16:14+02:00","type":"balancePlatform.outgoingTransfer.updated"}"##
            ),
            "Webhooks.Payments|post-balancePlatform.outgoingTransfer.updated-balancePlatform-outgoingTransfer-updated"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Payments.PaymentNotificationRequest.self,
                ##"{"data":{"accountHolder":{"description":"S. Eller - Staff 123","id":"AH32272223222B5CZW6QZ2V34"},"amount":{"currency":"EUR","value":-2000},"authCode":"397402","balanceAccount":{"description":"My Balance Account","id":"BA3227C223222B5B9SCR82TMV"},"balancePlatform":"YOUR_BALANCE_PLATFORM","creationDate":"2021-04-01T12:56:38+02:00","id":"1W1UG35QDNNE694X","merchantData":{"mcc":"7999","merchantId":"526567789012346","nameLocation":{"city":"Amsterdam","country":"NLD","name":"Store-ecom","rawData":"Store-ecom        Amsterdam     NLD"}},"modification":{"amount":{"currency":"EUR","value":-2000},"type":"Authorised"},"originalAmount":{"currency":"EUR","value":-2000},"paymentInstrument":{"description":"C. Holden - card","id":"PI32272223222B5CZW7BQ2V3T"},"processingType":"ecommerce","relayedAuthorisationData":{"metadata":{"key1":"value1","key2":"value2","key3":"value3"}},"status":"Authorised","transactionRulesResult":{"allRulesPassed":true},"validationResult":[{"result":"valid","type":"BalanceCheck"},{"result":"valid","type":"AccountLookup"},{"result":"valid","type":"RelayedAuthorisation"},{"result":"valid","type":"Screening"},{"result":"valid","type":"TransactionRules"},{"result":"valid","type":"TransactionValidation"},{"result":"valid","type":"PaymentInstrumentExpirationCheck"},{"result":"valid","type":"MaxAuthAmount"},{"result":"valid","type":"CVC2"}]},"environment":"test","timestamp":"2021-04-01T12:52:38+02:00","type":"balancePlatform.payment.created"}"##
            ),
            "Webhooks.Payments|post-balancePlatform.payment.created-balancePlatform-payment-created-authorized"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Payments.PaymentNotificationRequest.self,
                ##"{"data":{"accountHolder":{"description":"Liable account holder","id":"AH32272223222B59MTF7458DP","reference":"Liable account holder"},"amount":{"currency":"EUR","value":-15000},"balanceAccount":{"description":"Liable balance account","id":"BA3227C223222B5B9SCR82TMV"},"balancePlatform":"YOUR_BALANCE_PLATFORM","creationDate":"2021-05-03T15:20:06+02:00","id":"1W1UG35QQEBJLHZ8","modification":{"amount":{"currency":"EUR","value":-15000},"type":"Authorised"},"originalAmount":{"currency":"EUR","value":-15000},"status":"Authorised"},"environment":"test","timestamp":"2021-05-03T15:16:14+02:00","type":"balancePlatform.payment.created"}"##
            ),
            "Webhooks.Payments|post-balancePlatform.payment.created-balancePlatform-payment-created-funds-transfer"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Payments.PaymentNotificationRequest.self,
                ##"{"data":{"accountHolder":{"description":"S. Eller","id":"AH32272223222B59MTF7458DP"},"amount":{"currency":"EUR","value":2000},"balanceAccount":{"description":"My Balance Account","id":"BA3227C223222B5B9SCR82TMV"},"balancePlatform":"YOUR_BALANCE_PLATFORM","creationDate":"2021-04-13T13:35:17+02:00","id":"IZMP115QIFI1EXZK","modification":{"amount":{"currency":"EUR","value":2000},"type":"Authorised"},"originalAmount":{"currency":"EUR","value":2000},"paymentInstrument":{"description":"Test card","id":"PI3227C223222B5BKTS5RC3D3"},"status":"Authorised"},"environment":"test","timestamp":"2021-04-13T13:31:17+02:00","type":"balancePlatform.payment.created"}"##
            ),
            "Webhooks.Payments|post-balancePlatform.payment.created-balancePlatform-payment-created-refund-requested"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Payments.PaymentNotificationRequest.self,
                ##"{"data":{"accountHolder":{"description":"S. Eller - Staff 123","id":"AH32272223222B5CZW6QZ2V34"},"amount":{"currency":"EUR","value":-1000},"balanceAccount":{"description":"My Balance Account","id":"BA3227C223222B5B9SCR82TMV"},"balancePlatform":"YOUR_BALANCE_PLATFORM","creationDate":"2021-03-15T10:30:43+01:00","id":"2L470J5Q6VVUAWGT","merchantData":{"mcc":"7999","merchantId":"526567789012346","nameLocation":{"city":"Amsterdam","country":"NLD","name":"Store-ecom","rawData":"Store-ecom        Amsterdam     NLD"}},"modification":{"amount":{"currency":"EUR","value":-1000},"type":"Refused"},"originalAmount":{"currency":"EUR","value":-1000},"paymentInstrument":{"description":"C. Holden - card","id":"PI32272223222B5CZW7BQ2V3T"},"processingType":"ecommerce","status":"Refused","transactionRulesResult":{"allRulesPassed":false,"failedTransactionRules":[{"reason":"This event exceeds the maximum allowed number of transactions (1) in interval monthly","transactionRule":{"description":"Allow 1 transactions per month","id":"TR32272223222B5CSZ666CTKF","reference":"myRule12345"},"transactionRuleSource":{"id":"PI3227C223222B5BKTS5RC3D3","type":"PaymentInstrument"}}]},"validationResult":[{"result":"valid","type":"MaxAuthAmount"},{"result":"valid","type":"CVC2"},{"result":"valid","type":"BalanceCheck"},{"result":"valid","type":"AccountLookup"},{"result":"invalid","type":"TransactionRules"},{"result":"valid","type":"TransactionValidation"},{"result":"notApplicable","type":"RelayedAuthorisation"},{"result":"valid","type":"PaymentInstrumentExpirationCheck"},{"result":"valid","type":"Screening"}]},"environment":"test","timestamp":"2021-03-15T10:27:43+01:00","type":"balancePlatform.payment.created"}"##
            ),
            "Webhooks.Payments|post-balancePlatform.payment.created-balancePlatform-payment-created-rejected"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Payments.PaymentNotificationRequest.self,
                ##"{"data":{"accountHolder":{"description":"S.Hopper - Staff 123","id":"AH32272223222B5CZW6QZ2V34"},"amount":{"currency":"EUR","value":-2500},"authCode":"995167","balanceAccount":{"description":"My Balance Account","id":"BA3227C223222B5B9SCR82TMV"},"balancePlatform":"YOUR_BALANCE_PLATFORM","creationDate":"2021-03-25T11:42:05+01:00","id":"2L470J5QAVHDDZTW","merchantData":{"mcc":"7999","merchantId":"526567789012346","nameLocation":{"city":"Amsterdam","country":"NLD","name":"Store-ecom","rawData":"Store-ecom        Amsterdam     NLD"}},"modification":{"amount":{"currency":"EUR","value":2500},"type":"Expired"},"originalAmount":{"currency":"EUR","value":-2500},"paymentInstrument":{"description":"S.Hopper - card","id":"PI32272223222B5CZW7BQ2V3T"},"processingType":"ecommerce","relayedAuthorisationData":{"metadata":{"key1":"value1","key2":"value2","key3":"value3"}},"status":"Expired","transactionRulesResult":{"allRulesPassed":true},"validationResult":[{"result":"valid","type":"AccountLookup"},{"result":"valid","type":"PaymentInstrumentExpirationCheck"},{"result":"valid","type":"Screening"},{"result":"valid","type":"TransactionValidation"},{"result":"valid","type":"RelayedAuthorisation"},{"result":"valid","type":"BalanceCheck"},{"result":"valid","type":"CVC2"},{"result":"valid","type":"MaxAuthAmount"},{"result":"valid","type":"TransactionRules"}]},"environment":"test","timestamp":"2021-03-25T11:40:05+01:00","type":"balancePlatform.payment.updated"}"##
            ),
            "Webhooks.Payments|post-balancePlatform.payment.updated-balancePlatform-payment-updated-expired"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Payments.PaymentNotificationRequest.self,
                ##"{"data":{"accountHolder":{"description":"S.Hopper - Staff 123","id":"AH32272223222B5CZW6QZ2V34"},"amount":{"currency":"EUR","value":-2500},"authCode":"995167","balanceAccount":{"description":"My Balance Account","id":"BA3227C223222B5B9SCR82TMV"},"balancePlatform":"YOUR_BALANCE_PLATFORM","creationDate":"2021-03-25T11:42:05+01:00","id":"2L470J5QAVHDDZTW","merchantData":{"mcc":"7999","merchantId":"526567789012346","nameLocation":{"city":"Amsterdam","country":"NLD","name":"Store-ecom","rawData":"Store-ecom        Amsterdam     NLD"}},"modification":{"amount":{"currency":"EUR","value":1200},"type":"Expired"},"originalAmount":{"currency":"EUR","value":-2500},"paymentInstrument":{"description":"S.Hopper - card","id":"PI32272223222B5CZW7BQ2V3T"},"processingType":"ecommerce","relayedAuthorisationData":{"metadata":{"key1":"value1","key2":"value2","key3":"value3"}},"status":"Expired","transactionRulesResult":{"allRulesPassed":true},"validationResult":[{"result":"valid","type":"AccountLookup"},{"result":"valid","type":"PaymentInstrumentExpirationCheck"},{"result":"valid","type":"Screening"},{"result":"valid","type":"TransactionValidation"},{"result":"valid","type":"RelayedAuthorisation"},{"result":"valid","type":"BalanceCheck"},{"result":"valid","type":"CVC2"},{"result":"valid","type":"MaxAuthAmount"},{"result":"valid","type":"TransactionRules"}]},"environment":"test","timestamp":"2021-03-25T11:40:05+01:00","type":"balancePlatform.payment.updated"}"##
            ),
            "Webhooks.Payments|post-balancePlatform.payment.updated-balancePlatform-payment-updated-partially-cancelled"
        )
    }
}
