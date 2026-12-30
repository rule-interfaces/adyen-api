import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentRequest: Hashable, Sendable, JSON.Coded {
        @Named("SaleData")
        public var saleData: Adyen.Cloud.Device.SaleData
        @Named("PaymentTransaction")
        public var paymentTransaction: Adyen.Cloud.Device.PaymentTransaction
        @Named("PaymentData")
        public var paymentData: Adyen.Cloud.Device.PaymentData?
        @Named("LoyaltyData")
        public var loyaltyData: [Adyen.Cloud.Device.LoyaltyData]?

        @inline(never)
        public init(
            saleData: Adyen.Cloud.Device.SaleData,
            paymentTransaction: Adyen.Cloud.Device.PaymentTransaction,
            paymentData: Adyen.Cloud.Device.PaymentData? = nil,
            loyaltyData: [Adyen.Cloud.Device.LoyaltyData]? = nil
        ) {
            self.saleData = saleData
            self.paymentTransaction = paymentTransaction
            self.paymentData = paymentData
            self.loyaltyData = loyaltyData
        }
    }
}
