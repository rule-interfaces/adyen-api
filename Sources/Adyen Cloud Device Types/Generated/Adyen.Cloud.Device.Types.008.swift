import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceInquiryRequest: Hashable, Sendable, JSON.Coded {
        @Named("PaymentAccountReq")
        public var paymentAccountReq: Adyen.Cloud.Device.PaymentAccountReq?
        @Named("LoyaltyAccountReq")
        public var loyaltyAccountReq: Adyen.Cloud.Device.LoyaltyAccountReq?

        @inline(never)
        public init(paymentAccountReq: Adyen.Cloud.Device.PaymentAccountReq? = nil, loyaltyAccountReq: Adyen.Cloud.Device.LoyaltyAccountReq? = nil) {
            self.paymentAccountReq = paymentAccountReq
            self.loyaltyAccountReq = loyaltyAccountReq
        }
    }
}
