public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantNamesRestriction: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var value: [Adyen.Configuration.StringMatch]?

        public init(operation: String, value: [Adyen.Configuration.StringMatch]? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}
