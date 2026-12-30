import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KYCVerificationResult: Hashable, Sendable, JSON.Coded {
        @Named("accountHolder")
        public var accountHolder: Adyen.Platforms.Account.KYCCheckResult?
        @Named("legalArrangements")
        public var legalArrangements: [Adyen.Platforms.Account.KYCLegalArrangementCheckResult]?
        @Named("legalArrangementsEntities")
        public var legalArrangementsEntities: [Adyen.Platforms.Account.KYCLegalArrangementEntityCheckResult]?
        @Named("payoutMethods")
        public var payoutMethods: [Adyen.Platforms.Account.KYCPayoutMethodCheckResult]?
        public var shareholders: [Adyen.Platforms.Account.KYCShareholderCheckResult]?
        public var signatories: [Adyen.Platforms.Account.KYCSignatoryCheckResult]?
        @Named("ultimateParentCompany")
        public var ultimateParentCompany: [Adyen.Platforms.Account.KYCUltimateParentCompanyCheckResult]?

        public init(
            accountHolder: Adyen.Platforms.Account.KYCCheckResult? = nil,
            legalArrangements: [Adyen.Platforms.Account.KYCLegalArrangementCheckResult]? = nil,
            legalArrangementsEntities: [Adyen.Platforms.Account.KYCLegalArrangementEntityCheckResult]? = nil,
            payoutMethods: [Adyen.Platforms.Account.KYCPayoutMethodCheckResult]? = nil,
            shareholders: [Adyen.Platforms.Account.KYCShareholderCheckResult]? = nil,
            signatories: [Adyen.Platforms.Account.KYCSignatoryCheckResult]? = nil,
            ultimateParentCompany: [Adyen.Platforms.Account.KYCUltimateParentCompanyCheckResult]? = nil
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
