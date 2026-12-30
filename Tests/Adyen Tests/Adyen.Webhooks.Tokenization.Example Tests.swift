import Adyen_Webhooks_Tokenization
import Testing

@Suite struct `Adyen.Webhooks.Tokenization.Example Tests` {}

extension `Adyen.Webhooks.Tokenization.Example Tests` {
    @Test
    func `the examples of Webhooks.Tokenization are read and written`() throws {
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Tokenization.TokenizationAlreadyExistingDetailsNotificationRequest.self,
                ##"{"createdAt":"2025-06-30T16:40:23+02:00","data":{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","operation":"alreadyExisting","shopperReference":"YOUR_SHOPPER_REFERENCE","storedPaymentMethodId":"M5N7TQ4TG5PFWR50","type":"visastandarddebit"},"environment":"test","eventId":"QBQQ9DLNRHHKGK38","type":"recurring.token.alreadyExisting"}"##
            ),
            "Webhooks.Tokenization|post-recurring.token.alreadyExisting-recurring-token-alreadyExisting"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Tokenization.TokenizationCreatedDetailsNotificationRequest.self,
                ##"{"createdAt":"2025-06-30T16:40:23+02:00","data":{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","operation":"created","shopperReference":"YOUR_SHOPPER_REFERENCE","storedPaymentMethodId":"M5N7TQ4TG5PFWR50","type":"visastandarddebit"},"environment":"test","eventId":"QBQQ9DLNRHHKGK38","type":"recurring.token.created"}"##
            ),
            "Webhooks.Tokenization|post-recurring.token.created-recurring-token-created"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Tokenization.TokenizationDisabledDetailsNotificationRequest.self,
                ##"{"createdAt":"2025-06-30T16:40:23+02:00","data":{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","shopperReference":"YOUR_SHOPPER_REFERENCE","storedPaymentMethodId":"M5N7TQ4TG5PFWR50","type":"visastandarddebit"},"environment":"test","eventId":"QBQQ9DLNRHHKGK38","type":"recurring.token.disabled"}"##
            ),
            "Webhooks.Tokenization|post-recurring.token.disabled-recurring-token-disabled"
        )
        #expect(
            try Example.keeps(
                Adyen.Webhooks.Tokenization.TokenizationUpdatedDetailsNotificationRequest.self,
                ##"{"createdAt":"2025-06-30T16:40:23+02:00","data":{"merchantAccount":"YOUR_MERCHANT_ACCOUNT","operation":"updated","shopperReference":"YOUR_SHOPPER_REFERENCE","storedPaymentMethodId":"M5N7TQ4TG5PFWR50","type":"visastandarddebit"},"environment":"test","eventId":"QBQQ9DLNRHHKGK38","type":"recurring.token.updated"}"##
            ),
            "Webhooks.Tokenization|post-recurring.token.updated-recurring-token-updated"
        )
    }
}
