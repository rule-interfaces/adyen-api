import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderVerificationNotificationContent: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String?
        @Named("kycCheckStatusData")
        public var kycCheckStatusData: Adyen.Webhooks.Platforms.KYCCheckStatusData?
        @Named("legalArrangementCode")
        public var legalArrangementCode: String?
        @Named("legalArrangementEntityCode")
        public var legalArrangementEntityCode: String?
        @Named("payoutMethodCode")
        public var payoutMethodCode: String?
        @Named("shareholderCode")
        public var shareholderCode: String?
        @Named("signatoryCode")
        public var signatoryCode: String?

        public init(
            accountHolderCode: String? = nil,
            kycCheckStatusData: Adyen.Webhooks.Platforms.KYCCheckStatusData? = nil,
            legalArrangementCode: String? = nil,
            legalArrangementEntityCode: String? = nil,
            payoutMethodCode: String? = nil,
            shareholderCode: String? = nil,
            signatoryCode: String? = nil
        ) {
            self.accountHolderCode = accountHolderCode
            self.kycCheckStatusData = kycCheckStatusData
            self.legalArrangementCode = legalArrangementCode
            self.legalArrangementEntityCode = legalArrangementEntityCode
            self.payoutMethodCode = payoutMethodCode
            self.shareholderCode = shareholderCode
            self.signatoryCode = signatoryCode
        }
    }
}
