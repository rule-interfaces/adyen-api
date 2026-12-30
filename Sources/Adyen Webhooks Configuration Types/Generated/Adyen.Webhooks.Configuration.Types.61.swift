import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkTokenTriggeredRiskRule: Hashable, Sendable, JSON.Coded {
        public var reason: String?
        @Named("transactionRule")
        public var transactionRule: Adyen.Webhooks.Configuration.NetworkTokenRiskRuleData?
        @Named("transactionRuleSource")
        public var transactionRuleSource: Adyen.Webhooks.Configuration.NetworkTokenRiskRuleSource?

        public init(
            reason: String? = nil,
            transactionRule: Adyen.Webhooks.Configuration.NetworkTokenRiskRuleData? = nil,
            transactionRuleSource: Adyen.Webhooks.Configuration.NetworkTokenRiskRuleSource? = nil
        ) {
            self.reason = reason
            self.transactionRule = transactionRule
            self.transactionRuleSource = transactionRuleSource
        }
    }
}
