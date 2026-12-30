import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentResponse: Hashable, Sendable, JSON.Coded {
        @Named("Response")
        public var response: Adyen.Cloud.Device.Response
        @Named("SaleData")
        public var saleData: Adyen.Cloud.Device.SaleData
        @Named("POIData")
        public var poiData: Adyen.Cloud.Device.POIData
        @Named("PaymentResult")
        public var paymentResult: Adyen.Cloud.Device.PaymentResult?
        @Named("LoyaltyResult")
        public var loyaltyResult: [Adyen.Cloud.Device.LoyaltyResult]?
        @Named("PaymentReceipt")
        public var paymentReceipt: [Adyen.Cloud.Device.PaymentReceipt]?

        @inline(never)
        public init(
            response: Adyen.Cloud.Device.Response,
            saleData: Adyen.Cloud.Device.SaleData,
            poiData: Adyen.Cloud.Device.POIData,
            paymentResult: Adyen.Cloud.Device.PaymentResult? = nil,
            loyaltyResult: [Adyen.Cloud.Device.LoyaltyResult]? = nil,
            paymentReceipt: [Adyen.Cloud.Device.PaymentReceipt]? = nil
        ) {
            self.response = response
            self.saleData = saleData
            self.poiData = poiData
            self.paymentResult = paymentResult
            self.loyaltyResult = loyaltyResult
            self.paymentReceipt = paymentReceipt
        }
    }
}
