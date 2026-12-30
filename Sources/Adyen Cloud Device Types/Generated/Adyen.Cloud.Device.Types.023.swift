import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReconciliationRequest: Hashable, Sendable, JSON.Coded {
        @Named("ReconciliationType")
        public var reconciliationType: Adyen.Cloud.Device.ReconciliationRequest.ReconciliationType
        @Named("AcquirerID")
        public var acquirerId: [String]?
        @Named("POIReconciliationID")
        public var poiReconciliationId: String?

        public init(reconciliationType: Adyen.Cloud.Device.ReconciliationRequest.ReconciliationType, acquirerId: [String]? = nil, poiReconciliationId: String? = nil) {
            self.reconciliationType = reconciliationType
            self.acquirerId = acquirerId
            self.poiReconciliationId = poiReconciliationId
        }
    }
}

extension Adyen.Cloud.Device.ReconciliationRequest.ReconciliationType {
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

extension Adyen.Cloud.Device.ReconciliationRequest {
    public enum ReconciliationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saleReconciliation
        case acquirerSynchronisation
        case acquirerReconciliation
        case previousReconciliation
        case other(String)
    }
}
