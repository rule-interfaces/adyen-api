import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentTransaction: Hashable, Sendable, JSON.Coded {
        @Named("AmountsReq")
        public var amountsReq: Adyen.Cloud.Device.AmountsReq
        @Named("OriginalPOITransaction")
        public var originalPoiTransaction: Adyen.Cloud.Device.OriginalPOITransaction?
        @Named("TransactionConditions")
        public var transactionConditions: Adyen.Cloud.Device.TransactionConditions?

        public init(
            amountsReq: Adyen.Cloud.Device.AmountsReq,
            originalPoiTransaction: Adyen.Cloud.Device.OriginalPOITransaction? = nil,
            transactionConditions: Adyen.Cloud.Device.TransactionConditions? = nil
        ) {
            self.amountsReq = amountsReq
            self.originalPoiTransaction = originalPoiTransaction
            self.transactionConditions = transactionConditions
        }
    }
}
