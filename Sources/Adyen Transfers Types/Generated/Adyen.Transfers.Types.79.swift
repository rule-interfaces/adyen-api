import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionEventViolation: Hashable, Sendable, JSON.Coded {
        public var reason: String?
        @Named("transactionRule")
        public var transactionRule: Adyen.Transfers.TransactionRuleReference?
        @Named("transactionRuleSource")
        public var transactionRuleSource: Adyen.Transfers.TransactionRuleSource?

        public init(reason: String? = nil, transactionRule: Adyen.Transfers.TransactionRuleReference? = nil, transactionRuleSource: Adyen.Transfers.TransactionRuleSource? = nil) {
            self.reason = reason
            self.transactionRule = transactionRule
            self.transactionRuleSource = transactionRuleSource
        }
    }
}
