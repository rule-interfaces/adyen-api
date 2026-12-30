import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoyaltyResponse: Hashable, Sendable, JSON.Coded {
        @Named("Response")
        public var response: Adyen.Cloud.Device.Response
        @Named("SaleData")
        public var saleData: Adyen.Cloud.Device.SaleData
        @Named("POIData")
        public var poiData: Adyen.Cloud.Device.POIData
        @Named("LoyaltyResult")
        public var loyaltyResult: [Adyen.Cloud.Device.LoyaltyResult]?
        @Named("PaymentReceipt")
        public var paymentReceipt: [Adyen.Cloud.Device.PaymentReceipt]?

        public init(
            response: Adyen.Cloud.Device.Response,
            saleData: Adyen.Cloud.Device.SaleData,
            poiData: Adyen.Cloud.Device.POIData,
            loyaltyResult: [Adyen.Cloud.Device.LoyaltyResult]? = nil,
            paymentReceipt: [Adyen.Cloud.Device.PaymentReceipt]? = nil
        ) {
            self.response = response
            self.saleData = saleData
            self.poiData = poiData
            self.loyaltyResult = loyaltyResult
            self.paymentReceipt = paymentReceipt
        }
    }
}
