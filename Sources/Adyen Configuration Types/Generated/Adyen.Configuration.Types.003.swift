import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionRulesResponse: Hashable, Sendable, JSON.Coded {
        @Named("transactionRules")
        public var transactionRules: [Adyen.Configuration.TransactionRule]?

        public init(transactionRules: [Adyen.Configuration.TransactionRule]? = nil) {
            self.transactionRules = transactionRules
        }
    }
}
