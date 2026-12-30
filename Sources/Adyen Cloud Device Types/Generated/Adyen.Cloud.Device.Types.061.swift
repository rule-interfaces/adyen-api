import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReversalResponse: Hashable, Sendable, JSON.Coded {
        @Named("Response")
        public var response: Adyen.Cloud.Device.Response
        @Named("POIData")
        public var poiData: Adyen.Cloud.Device.POIData?
        @Named("OriginalPOITransaction")
        public var originalPoiTransaction: Adyen.Cloud.Device.OriginalPOITransaction?
        @Named("ReversedAmount")
        public var reversedAmount: JSON.Decimal?
        @Named("PaymentReceipt")
        public var paymentReceipt: [Adyen.Cloud.Device.PaymentReceipt]?

        public init(
            response: Adyen.Cloud.Device.Response,
            poiData: Adyen.Cloud.Device.POIData? = nil,
            originalPoiTransaction: Adyen.Cloud.Device.OriginalPOITransaction? = nil,
            reversedAmount: JSON.Decimal? = nil,
            paymentReceipt: [Adyen.Cloud.Device.PaymentReceipt]? = nil
        ) {
            self.response = response
            self.poiData = poiData
            self.originalPoiTransaction = originalPoiTransaction
            self.reversedAmount = reversedAmount
            self.paymentReceipt = paymentReceipt
        }
    }
}
