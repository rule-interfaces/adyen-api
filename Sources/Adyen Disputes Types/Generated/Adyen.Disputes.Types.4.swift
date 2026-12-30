import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Disputes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefenseReasonsResponse: Hashable, Sendable, JSON.Coded {
        @Named("disputeServiceResult")
        public var disputeServiceResult: Adyen.Disputes.DisputeServiceResult
        @Named("defenseReasons")
        public var defenseReasons: [Adyen.Disputes.DefenseReason]?

        public init(disputeServiceResult: Adyen.Disputes.DisputeServiceResult, defenseReasons: [Adyen.Disputes.DefenseReason]? = nil) {
            self.disputeServiceResult = disputeServiceResult
            self.defenseReasons = defenseReasons
        }
    }
}
