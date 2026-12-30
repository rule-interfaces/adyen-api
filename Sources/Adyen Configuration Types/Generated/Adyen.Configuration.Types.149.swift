public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenRequestorsRestriction: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var value: [String]?

        public init(operation: String, value: [String]? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}
