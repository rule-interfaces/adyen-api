import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentAccountStatus: Hashable, Sendable, JSON.Coded {
        @Named("PaymentInstrumentData")
        public var paymentInstrumentData: Adyen.Cloud.Device.PaymentInstrumentData?
        @Named("CurrentBalance")
        public var currentBalance: JSON.Decimal?
        @Named("Currency")
        public var currency: String?
        @Named("PaymentAcquirerData")
        public var paymentAcquirerData: Adyen.Cloud.Device.PaymentAcquirerData?

        @inline(never)
        public init(
            paymentInstrumentData: Adyen.Cloud.Device.PaymentInstrumentData? = nil,
            currentBalance: JSON.Decimal? = nil,
            currency: String? = nil,
            paymentAcquirerData: Adyen.Cloud.Device.PaymentAcquirerData? = nil
        ) {
            self.paymentInstrumentData = paymentInstrumentData
            self.currentBalance = currentBalance
            self.currency = currency
            self.paymentAcquirerData = paymentAcquirerData
        }
    }
}
