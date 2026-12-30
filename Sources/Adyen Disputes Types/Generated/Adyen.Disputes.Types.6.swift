import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupplyDefenseDocumentResponse: Hashable, Sendable, JSON.Coded {
        @Named("disputeServiceResult")
        public var disputeServiceResult: Adyen.Disputes.DisputeServiceResult

        public init(disputeServiceResult: Adyen.Disputes.DisputeServiceResult) {
            self.disputeServiceResult = disputeServiceResult
        }
    }
}
