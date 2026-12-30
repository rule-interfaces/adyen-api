public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InternationalTransactionRestriction: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var value: Bool?

        public init(operation: String, value: Bool? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}
