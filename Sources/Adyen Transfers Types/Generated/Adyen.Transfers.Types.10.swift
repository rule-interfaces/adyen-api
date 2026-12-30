import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferRequestReview: Hashable, Sendable, JSON.Coded {
        @Named("numberOfApprovalsRequired")
        public var numberOfApprovalsRequired: Int32?
        @Named("scaOnApproval")
        public var scaOnApproval: Bool?

        public init(numberOfApprovalsRequired: Int32? = nil, scaOnApproval: Bool? = nil) {
            self.numberOfApprovalsRequired = numberOfApprovalsRequired
            self.scaOnApproval = scaOnApproval
        }
    }
}
