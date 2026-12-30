import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReconciliationResponse: Hashable, Sendable, JSON.Coded {
        @Named("Response")
        public var response: Adyen.Cloud.Device.Response
        @Named("ReconciliationType")
        public var reconciliationType: Adyen.Cloud.Device.ReconciliationResponse.ReconciliationType
        @Named("POIReconciliationID")
        public var poiReconciliationId: String?
        @Named("TransactionTotals")
        public var transactionTotals: [Adyen.Cloud.Device.TransactionTotals]?

        public init(
            response: Adyen.Cloud.Device.Response,
            reconciliationType: Adyen.Cloud.Device.ReconciliationResponse.ReconciliationType,
            poiReconciliationId: String? = nil,
            transactionTotals: [Adyen.Cloud.Device.TransactionTotals]? = nil
        ) {
            self.response = response
            self.reconciliationType = reconciliationType
            self.poiReconciliationId = poiReconciliationId
            self.transactionTotals = transactionTotals
        }
    }
}

extension Adyen.Cloud.Device.ReconciliationResponse.ReconciliationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SaleReconciliation": .saleReconciliation
            case "AcquirerSynchronisation": .acquirerSynchronisation
            case "AcquirerReconciliation": .acquirerReconciliation
            case "PreviousReconciliation": .previousReconciliation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .saleReconciliation: "SaleReconciliation"
        case .acquirerSynchronisation: "AcquirerSynchronisation"
        case .acquirerReconciliation: "AcquirerReconciliation"
        case .previousReconciliation: "PreviousReconciliation"
        case .other(let value): value
        }
    }
}

extension Adyen.Cloud.Device.ReconciliationResponse {
    public enum ReconciliationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saleReconciliation
        case acquirerSynchronisation
        case acquirerReconciliation
        case previousReconciliation
        case other(String)
    }
}
