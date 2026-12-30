public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Payments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelayedAuthorisationData: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: String]?
        public var reference: String?
        public var status: String?

        public init(metadata: [String: String]? = nil, reference: String? = nil, status: String? = nil) {
            self.metadata = metadata
            self.reference = reference
            self.status = status
        }
    }
}
