import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionRuleReference: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        @Named("outcomeType")
        public var outcomeType: String?
        public var reference: String?
        public var score: Int32?

        public init(description: String? = nil, id: String? = nil, outcomeType: String? = nil, reference: String? = nil, score: Int32? = nil) {
            self.description = description
            self.id = id
            self.outcomeType = outcomeType
            self.reference = reference
            self.score = score
        }
    }
}
