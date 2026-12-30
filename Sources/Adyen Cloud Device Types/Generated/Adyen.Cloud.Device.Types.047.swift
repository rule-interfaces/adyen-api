import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardAcquisitionResponse: Hashable, Sendable, JSON.Coded {
        @Named("Response")
        public var response: Adyen.Cloud.Device.Response
        @Named("SaleData")
        public var saleData: Adyen.Cloud.Device.SaleData
        @Named("POIData")
        public var poiData: Adyen.Cloud.Device.POIData
        @Named("PaymentBrand")
        public var paymentBrand: [String]?
        @Named("PaymentInstrumentData")
        public var paymentInstrumentData: Adyen.Cloud.Device.PaymentInstrumentData?
        @Named("LoyaltyAccount")
        public var loyaltyAccount: [Adyen.Cloud.Device.LoyaltyAccount]?

        @inline(never)
        public init(
            response: Adyen.Cloud.Device.Response,
            saleData: Adyen.Cloud.Device.SaleData,
            poiData: Adyen.Cloud.Device.POIData,
            paymentBrand: [String]? = nil,
            paymentInstrumentData: Adyen.Cloud.Device.PaymentInstrumentData? = nil,
            loyaltyAccount: [Adyen.Cloud.Device.LoyaltyAccount]? = nil
        ) {
            self.response = response
            self.saleData = saleData
            self.poiData = poiData
            self.paymentBrand = paymentBrand
            self.paymentInstrumentData = paymentInstrumentData
            self.loyaltyAccount = loyaltyAccount
        }
    }
}
