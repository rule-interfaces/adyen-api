import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentInstrumentNotificationData: Hashable, Sendable, JSON.Coded {
        @Named("balancePlatform")
        public var balancePlatform: String?
        @Named("paymentInstrument")
        public var paymentInstrument: Adyen.Webhooks.Configuration.PaymentInstrument?

        @inline(never)
        public init(balancePlatform: String? = nil, paymentInstrument: Adyen.Webhooks.Configuration.PaymentInstrument? = nil) {
            self.balancePlatform = balancePlatform
            self.paymentInstrument = paymentInstrument
        }
    }
}
