import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTotalsResponse: Hashable, Sendable, JSON.Coded {
        @Named("Response")
        public var response: Adyen.Cloud.Device.Response
        @Named("POIReconciliationID")
        public var poiReconciliationId: String
        @Named("TransactionTotals")
        public var transactionTotals: [Adyen.Cloud.Device.TransactionTotals]?

        public init(response: Adyen.Cloud.Device.Response, poiReconciliationId: String, transactionTotals: [Adyen.Cloud.Device.TransactionTotals]? = nil) {
            self.response = response
            self.poiReconciliationId = poiReconciliationId
            self.transactionTotals = transactionTotals
        }
    }
}
