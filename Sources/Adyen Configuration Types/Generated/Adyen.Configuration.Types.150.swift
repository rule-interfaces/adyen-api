public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TotalAmountRestriction: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var value: Adyen.Configuration.Amount?

        public init(operation: String, value: Adyen.Configuration.Amount? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}
