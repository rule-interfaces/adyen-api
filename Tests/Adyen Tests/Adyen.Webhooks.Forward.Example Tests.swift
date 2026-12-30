import Adyen_Webhooks_Forward
import Testing

@Suite struct `Adyen.Webhooks.Forward.Example Tests` {}

extension `Adyen.Webhooks.Forward.Example Tests` {
    @Test
    func `the examples of Webhooks.Forward are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Forward.ForwardApiNotificationRequest.self,
                ##"{"createdAt":"2023-02-27T16:14:06+01:00","data":{"amountCurrency":"EUR","amountValue":100,"eventDateTime":"2023-02-27T16:14:06+01:00","externalPartyResponseBody":"{\"status\": \"success\"}","externalPsp":"adyen","externalPspTransactionStatus":"Authorised","merchantAccountCode":"YOUR_MERCHANT_ACCOUNT","merchantCountryCode":"NL","merchantReference":"YOUR_ORDER_REFERENCE","pspReference":"QFQTPCQ8HXSKGK82","scheme":"visa","shopperReference":"YOUR_SHOPPER_REFERENCE","storedPaymentMethodId":"M5N7TQ4TG5PFWR50"},"environment":"test","type":"forwardApi.notification","version":"1"}"##
            ),
            "Webhooks.Forward|post-forwardApi.notification-recurring-forwardApi.notification"
        )
    }
}
