import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionRulesResult: Hashable, Sendable, JSON.Coded {
        public var advice: String?
        @Named("allHardBlockRulesPassed")
        public var allHardBlockRulesPassed: Bool?
        public var score: Int32?
        @Named("triggeredTransactionRules")
        public var triggeredTransactionRules: [Adyen.Transfers.TransactionEventViolation]?

        public init(advice: String? = nil, allHardBlockRulesPassed: Bool? = nil, score: Int32? = nil, triggeredTransactionRules: [Adyen.Transfers.TransactionEventViolation]? = nil) {
            self.advice = advice
            self.allHardBlockRulesPassed = allHardBlockRulesPassed
            self.score = score
            self.triggeredTransactionRules = triggeredTransactionRules
        }
    }
}
