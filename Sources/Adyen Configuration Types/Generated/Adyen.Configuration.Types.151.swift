public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WalletProviderAccountScoreRestriction: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var value: Int32?

        public init(operation: String, value: Int32? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}
