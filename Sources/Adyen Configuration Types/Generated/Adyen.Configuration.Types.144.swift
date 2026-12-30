public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskScoresRestriction: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var value: Adyen.Configuration.RiskScores?

        public init(operation: String, value: Adyen.Configuration.RiskScores? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}
