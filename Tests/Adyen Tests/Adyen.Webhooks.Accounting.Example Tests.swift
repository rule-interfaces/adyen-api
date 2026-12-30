import Adyen_Webhooks_Accounting
import Testing

@Suite struct `Adyen.Webhooks.Accounting.Example Tests` {}

extension `Adyen.Webhooks.Accounting.Example Tests` {
    @Test
    func `the examples of Webhooks.Accounting are read and written`() throws {
        #expect(
            try Example.roundTrips(
                Adyen.Webhooks.Accounting.TransferNotificationRequest.self,
                ##"{"data":{"accountHolder":{"description":"Your description for the account holder","id":"AH00000000000000000000001","reference":"Your reference for the account holder"},"amount":{"currency":"EUR","value":9999},"balanceAccount":{"id":"BA00000000000000000000001"},"balanceAccountId":"BA00000000000000000000001","balancePlatform":"YOUR_BALANCE_PLATFORM","category":"platformPayment","creationDate":"2022-08-15T13:30:05+02:00","description":"Your description for the transfer","direction":"incoming","events":[{"bookingDate":"2022-08-15T13:30:18+02:00","mutations":[],"status":"received"}],"id":"3JY1Y65VWIRGUETT","modificationMerchantReference":"<auto>","modificationPspReference":"8026605630053940","paymentMerchantReference":"Payment reference","pspPaymentReference":"CWBC43ZX2VTFWR82","reason":"approved","reference":"Your reference for the transfer","sequenceNumber":1,"status":"received","type":"capture"},"environment":"test","type":"balancePlatform.transfer.created"}"##
            ),
            "Webhooks.Accounting|post-balancePlatform.transfer.created-balancePlatform-transfer-created"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Accounting.BalancePlatformNotificationResponse.self,
                ##"{"notificationResponse":"[accepted]"}"##
            ),
            "Webhooks.Accounting|WebhookAck"
        )
        #expect(
            try Example.roundTrips(
                Adyen.Webhooks.Accounting.TransferNotificationRequest.self,
                ##"{"data":{"accountHolder":{"description":"Your description for the account holder","id":"AH00000000000000000000001","reference":"Your reference for the account holder"},"amount":{"currency":"EUR","value":9999},"balanceAccount":{"id":"BA00000000000000000000001"},"balanceAccountId":"BA00000000000000000000001","balancePlatform":"YOUR_BALANCE_PLATFORM","balances":[{"currency":"EUR","reserved":9999}],"category":"platformPayment","creationDate":"2022-08-15T13:30:05+02:00","description":"Your description for the transfer","direction":"incoming","events":[{"bookingDate":"2022-08-15T13:30:18+02:00","mutations":[],"status":"received"},{"bookingDate":"2022-08-15T13:30:18+02:00","mutations":[{"currency":"EUR","reserved":9999}],"status":"authorised"}],"id":"3JY1Y65VWIRGUETT","modificationMerchantReference":"<auto>","modificationPspReference":"8026605630053940","paymentMerchantReference":"Payment reference","pspPaymentReference":"CWBC43ZX2VTFWR82","reason":"approved","reference":"Your reference for the transfer","sequenceNumber":2,"status":"authorised","type":"capture"},"environment":"test","type":"balancePlatform.transfer.updated"}"##
            ),
            "Webhooks.Accounting|post-balancePlatform.transfer.updated-balancePlatform-transfer-updated"
        )
    }
}
