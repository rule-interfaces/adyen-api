import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelayedAuthorisationRequest: Hashable, Sendable, JSON.Coded {
        @Named("accountHolder")
        public var accountHolder: Adyen.Webhooks.Relayed.Authorisation.ResourceReference?
        public var amount: Adyen.Webhooks.Relayed.Authorisation.Amount?
        @Named("amountAdjustments")
        public var amountAdjustments: [Adyen.Webhooks.Relayed.Authorisation.AmountAdjustment]?
        @Named("authCode")
        public var authCode: String?
        @Named("authorisationDecision")
        public var authorisationDecision: Adyen.Webhooks.Relayed.Authorisation.AuthorisationDecisionRequest?
        @Named("authorisationType")
        public var authorisationType: String?
        @Named("balanceAccount")
        public var balanceAccount: Adyen.Webhooks.Relayed.Authorisation.ResourceReference?
        @Named("balanceMutations")
        public var balanceMutations: [Adyen.Webhooks.Relayed.Authorisation.BalanceMutation]?
        @Named("balancePlatform")
        public var balancePlatform: String?
        @Named("entryMode")
        public var entryMode: String?
        public var environment: String?
        public var id: String?
        @Named("merchantData")
        public var merchantData: Adyen.Webhooks.Relayed.Authorisation.MerchantData?
        @Named("originalAmount")
        public var originalAmount: Adyen.Webhooks.Relayed.Authorisation.Amount?
        @Named("paymentInstrument")
        public var paymentInstrument: Adyen.Webhooks.Relayed.Authorisation.PaymentInstrument?
        @Named("processingType")
        public var processingType: String?
        public var reference: String?
        @Named("schemeRiskScore")
        public var schemeRiskScore: Int32?
        @Named("schemeTraceId")
        public var schemeTraceId: String?
        @Named("schemeUniqueTransactionId")
        public var schemeUniqueTransactionId: String?
        public var scores: [Adyen.Webhooks.Relayed.Authorisation.TransactionScoring]?
        @Named("threeDSecure")
        public var threeDSecure: Adyen.Webhooks.Relayed.Authorisation.ThreeDSecure?
        @Named("transactionRulesResult")
        public var transactionRulesResult: Adyen.Webhooks.Relayed.Authorisation.TransactionRulesResult?
        public var type: String?
        @Named("validationResult")
        public var validationResult: [Adyen.Webhooks.Relayed.Authorisation.ValidationResult]?

        @inline(never)
        public init(
            accountHolder: Adyen.Webhooks.Relayed.Authorisation.ResourceReference? = nil,
            amount: Adyen.Webhooks.Relayed.Authorisation.Amount? = nil,
            amountAdjustments: [Adyen.Webhooks.Relayed.Authorisation.AmountAdjustment]? = nil,
            authCode: String? = nil,
            authorisationDecision: Adyen.Webhooks.Relayed.Authorisation.AuthorisationDecisionRequest? = nil,
            authorisationType: String? = nil,
            balanceAccount: Adyen.Webhooks.Relayed.Authorisation.ResourceReference? = nil,
            balanceMutations: [Adyen.Webhooks.Relayed.Authorisation.BalanceMutation]? = nil,
            balancePlatform: String? = nil,
            entryMode: String? = nil,
            environment: String? = nil,
            id: String? = nil,
            merchantData: Adyen.Webhooks.Relayed.Authorisation.MerchantData? = nil,
            originalAmount: Adyen.Webhooks.Relayed.Authorisation.Amount? = nil,
            paymentInstrument: Adyen.Webhooks.Relayed.Authorisation.PaymentInstrument? = nil,
            processingType: String? = nil,
            reference: String? = nil,
            schemeRiskScore: Int32? = nil,
            schemeTraceId: String? = nil,
            schemeUniqueTransactionId: String? = nil,
            scores: [Adyen.Webhooks.Relayed.Authorisation.TransactionScoring]? = nil,
            threeDSecure: Adyen.Webhooks.Relayed.Authorisation.ThreeDSecure? = nil,
            transactionRulesResult: Adyen.Webhooks.Relayed.Authorisation.TransactionRulesResult? = nil,
            type: String? = nil,
            validationResult: [Adyen.Webhooks.Relayed.Authorisation.ValidationResult]? = nil
        ) {
            self.accountHolder = accountHolder
            self.amount = amount
            self.amountAdjustments = amountAdjustments
            self.authCode = authCode
            self.authorisationDecision = authorisationDecision
            self.authorisationType = authorisationType
            self.balanceAccount = balanceAccount
            self.balanceMutations = balanceMutations
            self.balancePlatform = balancePlatform
            self.entryMode = entryMode
            self.environment = environment
            self.id = id
            self.merchantData = merchantData
            self.originalAmount = originalAmount
            self.paymentInstrument = paymentInstrument
            self.processingType = processingType
            self.reference = reference
            self.schemeRiskScore = schemeRiskScore
            self.schemeTraceId = schemeTraceId
            self.schemeUniqueTransactionId = schemeUniqueTransactionId
            self.scores = scores
            self.threeDSecure = threeDSecure
            self.transactionRulesResult = transactionRulesResult
            self.type = type
            self.validationResult = validationResult
        }
    }
}
