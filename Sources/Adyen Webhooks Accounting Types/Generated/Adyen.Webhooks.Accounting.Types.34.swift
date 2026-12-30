public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionRuleReference: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var reference: String?

        public init(description: String? = nil, id: String? = nil, reference: String? = nil) {
            self.description = description
            self.id = id
            self.reference = reference
        }
    }
}
