import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionEventViolation: Hashable, Sendable, JSON.Coded {
        public var reason: String?
        @Named("transactionRule")
        public var transactionRule: Adyen.Webhooks.Accounting.TransactionRuleReference?
        @Named("transactionRuleSource")
        public var transactionRuleSource: Adyen.Webhooks.Accounting.TransactionRuleSource?

        public init(reason: String? = nil, transactionRule: Adyen.Webhooks.Accounting.TransactionRuleReference? = nil, transactionRuleSource: Adyen.Webhooks.Accounting.TransactionRuleSource? = nil) {
            self.reason = reason
            self.transactionRule = transactionRule
            self.transactionRuleSource = transactionRuleSource
        }
    }
}
