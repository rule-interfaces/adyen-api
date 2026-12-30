public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfidenceScore: Hashable, Sendable, JSON.Coded {
        public var errors: [String]?
        public var score: Double?

        public init(errors: [String]? = nil, score: Double? = nil) {
            self.errors = errors
            self.score = score
        }
    }
}
