public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelayedAuthorisationData2: Hashable, Sendable, JSON.Coded {
        public var metadata: [String: String]?
        public var reference: String?

        public init(metadata: [String: String]? = nil, reference: String? = nil) {
            self.metadata = metadata
            self.reference = reference
        }
    }
}
