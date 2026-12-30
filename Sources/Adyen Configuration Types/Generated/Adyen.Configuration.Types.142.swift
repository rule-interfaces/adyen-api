public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MerchantsRestriction: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var value: [Adyen.Configuration.MerchantAcquirerPair]?

        public init(operation: String, value: [Adyen.Configuration.MerchantAcquirerPair]? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}
