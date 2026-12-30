import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BalanceInquiryResponse: Hashable, Sendable, JSON.Coded {
        @Named("Response")
        public var response: Adyen.Cloud.Device.Response
        @Named("PaymentAccountStatus")
        public var paymentAccountStatus: Adyen.Cloud.Device.PaymentAccountStatus?
        @Named("PaymentReceipt")
        public var paymentReceipt: [Adyen.Cloud.Device.PaymentReceipt]?

        @inline(never)
        public init(response: Adyen.Cloud.Device.Response, paymentAccountStatus: Adyen.Cloud.Device.PaymentAccountStatus? = nil, paymentReceipt: [Adyen.Cloud.Device.PaymentReceipt]? = nil) {
            self.response = response
            self.paymentAccountStatus = paymentAccountStatus
            self.paymentReceipt = paymentReceipt
        }
    }
}
