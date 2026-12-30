import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardAcquisitionRequest: Hashable, Sendable, JSON.Coded {
        @Named("SaleData")
        public var saleData: Adyen.Cloud.Device.SaleData
        @Named("CardAcquisitionTransaction")
        public var cardAcquisitionTransaction: Adyen.Cloud.Device.CardAcquisitionTransaction

        public init(saleData: Adyen.Cloud.Device.SaleData, cardAcquisitionTransaction: Adyen.Cloud.Device.CardAcquisitionTransaction) {
            self.saleData = saleData
            self.cardAcquisitionTransaction = cardAcquisitionTransaction
        }
    }
}
