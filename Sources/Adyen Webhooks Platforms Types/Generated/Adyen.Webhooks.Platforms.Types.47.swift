import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KYCVerificationResult: Hashable, Sendable, JSON.Coded {
        @Named("accountHolder")
        public var accountHolder: Adyen.Webhooks.Platforms.KYCCheckResult?
        @Named("legalArrangements")
        public var legalArrangements: [Adyen.Webhooks.Platforms.KYCLegalArrangementCheckResult]?
        @Named("legalArrangementsEntities")
        public var legalArrangementsEntities: [Adyen.Webhooks.Platforms.KYCLegalArrangementEntityCheckResult]?
        @Named("payoutMethods")
        public var payoutMethods: [Adyen.Webhooks.Platforms.KYCPayoutMethodCheckResult]?
        public var shareholders: [Adyen.Webhooks.Platforms.KYCShareholderCheckResult]?
        public var signatories: [Adyen.Webhooks.Platforms.KYCSignatoryCheckResult]?
        @Named("ultimateParentCompany")
        public var ultimateParentCompany: [Adyen.Webhooks.Platforms.KYCUltimateParentCompanyCheckResult]?

        public init(
            accountHolder: Adyen.Webhooks.Platforms.KYCCheckResult? = nil,
            legalArrangements: [Adyen.Webhooks.Platforms.KYCLegalArrangementCheckResult]? = nil,
            legalArrangementsEntities: [Adyen.Webhooks.Platforms.KYCLegalArrangementEntityCheckResult]? = nil,
            payoutMethods: [Adyen.Webhooks.Platforms.KYCPayoutMethodCheckResult]? = nil,
            shareholders: [Adyen.Webhooks.Platforms.KYCShareholderCheckResult]? = nil,
            signatories: [Adyen.Webhooks.Platforms.KYCSignatoryCheckResult]? = nil,
            ultimateParentCompany: [Adyen.Webhooks.Platforms.KYCUltimateParentCompanyCheckResult]? = nil
        ) {
            self.accountHolder = accountHolder
            self.legalArrangements = legalArrangements
            self.legalArrangementsEntities = legalArrangementsEntities
            self.payoutMethods = payoutMethods
            self.shareholders = shareholders
            self.signatories = signatories
            self.ultimateParentCompany = ultimateParentCompany
        }
    }
}
