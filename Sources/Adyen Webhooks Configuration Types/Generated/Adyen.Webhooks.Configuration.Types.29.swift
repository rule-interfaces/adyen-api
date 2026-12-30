import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkTokenNotificationDataV2: Hashable, Sendable, JSON.Coded {
        public var authentication: Adyen.Webhooks.Configuration.TokenAuthentication?
        @Named("authenticationApplied")
        public var authenticationApplied: Bool?
        @Named("balancePlatform")
        public var balancePlatform: String?
        public var decision: String?
        public var id: String?
        @Named("paymentInstrumentId")
        public var paymentInstrumentId: String?
        @Named("schemeRiskScore")
        public var schemeRiskScore: String?
        public var status: String?
        @Named("tokenLastFour")
        public var tokenLastFour: String?
        @Named("tokenRequestor")
        public var tokenRequestor: Adyen.Webhooks.Configuration.NetworkTokenRequestor?
        @Named("transactionRulesResult")
        public var transactionRulesResult: Adyen.Webhooks.Configuration.NetworkTokenTransactionRulesResult?
        public var type: String?
        @Named("validationFacts")
        public var validationFacts: [Adyen.Webhooks.Configuration.ValidationFacts]?
        public var wallet: Adyen.Webhooks.Configuration.Wallet?

        public init(
            authentication: Adyen.Webhooks.Configuration.TokenAuthentication? = nil,
            authenticationApplied: Bool? = nil,
            balancePlatform: String? = nil,
            decision: String? = nil,
            id: String? = nil,
            paymentInstrumentId: String? = nil,
            schemeRiskScore: String? = nil,
            status: String? = nil,
            tokenLastFour: String? = nil,
            tokenRequestor: Adyen.Webhooks.Configuration.NetworkTokenRequestor? = nil,
            transactionRulesResult: Adyen.Webhooks.Configuration.NetworkTokenTransactionRulesResult? = nil,
            type: String? = nil,
            validationFacts: [Adyen.Webhooks.Configuration.ValidationFacts]? = nil,
            wallet: Adyen.Webhooks.Configuration.Wallet? = nil
        ) {
            self.authentication = authentication
            self.authenticationApplied = authenticationApplied
            self.balancePlatform = balancePlatform
            self.decision = decision
            self.id = id
            self.paymentInstrumentId = paymentInstrumentId
            self.schemeRiskScore = schemeRiskScore
            self.status = status
            self.tokenLastFour = tokenLastFour
            self.tokenRequestor = tokenRequestor
            self.transactionRulesResult = transactionRulesResult
            self.type = type
            self.validationFacts = validationFacts
            self.wallet = wallet
        }
    }
}
