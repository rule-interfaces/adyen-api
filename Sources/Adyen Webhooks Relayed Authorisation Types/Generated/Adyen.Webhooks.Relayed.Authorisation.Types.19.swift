import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionEventViolation: Hashable, Sendable, JSON.Coded {
        public var reason: String?
        @Named("transactionRule")
        public var transactionRule: Adyen.Webhooks.Relayed.Authorisation.TransactionRuleReference?
        @Named("transactionRuleSource")
        public var transactionRuleSource: Adyen.Webhooks.Relayed.Authorisation.TransactionRuleSource?

        public init(
            reason: String? = nil,
            transactionRule: Adyen.Webhooks.Relayed.Authorisation.TransactionRuleReference? = nil,
            transactionRuleSource: Adyen.Webhooks.Relayed.Authorisation.TransactionRuleSource? = nil
        ) {
            self.reason = reason
            self.transactionRule = transactionRule
            self.transactionRuleSource = transactionRuleSource
        }
    }
}
