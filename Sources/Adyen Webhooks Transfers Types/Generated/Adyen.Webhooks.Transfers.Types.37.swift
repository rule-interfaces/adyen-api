import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionEventViolation: Hashable, Sendable, JSON.Coded {
        public var reason: String?
        @Named("transactionRule")
        public var transactionRule: Adyen.Webhooks.Transfers.TransactionRuleReference?
        @Named("transactionRuleSource")
        public var transactionRuleSource: Adyen.Webhooks.Transfers.TransactionRuleSource?

        public init(reason: String? = nil, transactionRule: Adyen.Webhooks.Transfers.TransactionRuleReference? = nil, transactionRuleSource: Adyen.Webhooks.Transfers.TransactionRuleSource? = nil) {
            self.reason = reason
            self.transactionRule = transactionRule
            self.transactionRuleSource = transactionRuleSource
        }
    }
}
