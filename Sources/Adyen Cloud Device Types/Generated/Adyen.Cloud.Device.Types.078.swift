import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct POIData: Hashable, Sendable, JSON.Coded {
        @Named("POITransactionID")
        public var poiTransactionId: Adyen.Cloud.Device.TransactionIDType
        @Named("POIReconciliationID")
        public var poiReconciliationId: String?

        public init(poiTransactionId: Adyen.Cloud.Device.TransactionIDType, poiReconciliationId: String? = nil) {
            self.poiTransactionId = poiTransactionId
            self.poiReconciliationId = poiReconciliationId
        }
    }
}
