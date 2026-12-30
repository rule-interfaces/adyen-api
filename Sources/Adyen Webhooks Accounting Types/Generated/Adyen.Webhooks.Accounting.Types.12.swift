import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionRulesResult: Hashable, Sendable, JSON.Coded {
        public var advice: String?
        @Named("allRulesPassed")
        public var allRulesPassed: Bool?
        @Named("failedTransactionRules")
        public var failedTransactionRules: [Adyen.Webhooks.Accounting.TransactionEventViolation]?
        public var score: Int32?

        public init(advice: String? = nil, allRulesPassed: Bool? = nil, failedTransactionRules: [Adyen.Webhooks.Accounting.TransactionEventViolation]? = nil, score: Int32? = nil) {
            self.advice = advice
            self.allRulesPassed = allRulesPassed
            self.failedTransactionRules = failedTransactionRules
            self.score = score
        }
    }
}
