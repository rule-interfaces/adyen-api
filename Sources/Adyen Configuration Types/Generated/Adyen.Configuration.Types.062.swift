import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionRuleResponse: Hashable, Sendable, JSON.Coded {
        @Named("transactionRule")
        public var transactionRule: Adyen.Configuration.TransactionRule?

        @inline(never)
        public init(transactionRule: Adyen.Configuration.TransactionRule? = nil) {
            self.transactionRule = transactionRule
        }
    }
}
