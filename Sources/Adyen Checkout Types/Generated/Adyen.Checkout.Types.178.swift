import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreeDS2ResponseData: Hashable, Sendable, JSON.Coded {
        @Named("acsChallengeMandated")
        public var acsChallengeMandated: String?
        @Named("acsOperatorID")
        public var acsOperatorId: String?
        @Named("acsReferenceNumber")
        public var acsReferenceNumber: String?
        @Named("acsSignedContent")
        public var acsSignedContent: String?
        @Named("acsTransID")
        public var acsTransId: String?
        @Named("acsURL")
        public var acsUrl: String?
        @Named("authenticationType")
        public var authenticationType: String?
        @Named("cardHolderInfo")
        public var cardHolderInfo: String?
        @Named("cavvAlgorithm")
        public var cavvAlgorithm: String?
        @Named("challengeIndicator")
        public var challengeIndicator: String?
        @Named("dsReferenceNumber")
        public var dsReferenceNumber: String?
        @Named("dsTransID")
        public var dsTransId: String?
        @Named("exemptionIndicator")
        public var exemptionIndicator: String?
        @Named("messageVersion")
        public var messageVersion: String?
        @Named("riskScore")
        public var riskScore: String?
        @Named("sdkEphemPubKey")
        public var sdkEphemPubKey: String?
        @Named("threeDSServerTransID")
        public var threeDsServerTransId: String?
        @Named("transStatus")
        public var transStatus: String?
        @Named("transStatusReason")
        public var transStatusReason: String?

        public init(
            acsChallengeMandated: String? = nil,
            acsOperatorId: String? = nil,
            acsReferenceNumber: String? = nil,
            acsSignedContent: String? = nil,
            acsTransId: String? = nil,
            acsUrl: String? = nil,
            authenticationType: String? = nil,
            cardHolderInfo: String? = nil,
            cavvAlgorithm: String? = nil,
            challengeIndicator: String? = nil,
            dsReferenceNumber: String? = nil,
            dsTransId: String? = nil,
            exemptionIndicator: String? = nil,
            messageVersion: String? = nil,
            riskScore: String? = nil,
            sdkEphemPubKey: String? = nil,
            threeDsServerTransId: String? = nil,
            transStatus: String? = nil,
            transStatusReason: String? = nil
        ) {
            self.acsChallengeMandated = acsChallengeMandated
            self.acsOperatorId = acsOperatorId
            self.acsReferenceNumber = acsReferenceNumber
            self.acsSignedContent = acsSignedContent
            self.acsTransId = acsTransId
            self.acsUrl = acsUrl
            self.authenticationType = authenticationType
            self.cardHolderInfo = cardHolderInfo
            self.cavvAlgorithm = cavvAlgorithm
            self.challengeIndicator = challengeIndicator
            self.dsReferenceNumber = dsReferenceNumber
            self.dsTransId = dsTransId
            self.exemptionIndicator = exemptionIndicator
            self.messageVersion = messageVersion
            self.riskScore = riskScore
            self.sdkEphemPubKey = sdkEphemPubKey
            self.threeDsServerTransId = threeDsServerTransId
            self.transStatus = transStatus
            self.transStatusReason = transStatusReason
        }
    }
}
