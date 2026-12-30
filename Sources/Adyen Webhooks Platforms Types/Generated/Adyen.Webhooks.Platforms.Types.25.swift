import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAccountHolderResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String?
        @Named("accountHolderCode")
        public var accountHolderCode: String?
        @Named("accountHolderDetails")
        public var accountHolderDetails: Adyen.Webhooks.Platforms.AccountHolderDetails?
        @Named("accountHolderStatus")
        public var accountHolderStatus: Adyen.Webhooks.Platforms.AccountHolderStatus?
        public var description: String?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]?
        @Named("legalEntity")
        public var legalEntity: Adyen.Webhooks.Platforms.CreateAccountHolderResponse.LegalEntity?
        @Named("primaryCurrency")
        public var primaryCurrency: String?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: String?
        public var verification: Adyen.Webhooks.Platforms.KYCVerificationResult?
        @Named("verificationProfile")
        public var verificationProfile: String?

        @inline(never)
        public init(
            accountCode: String? = nil,
            accountHolderCode: String? = nil,
            accountHolderDetails: Adyen.Webhooks.Platforms.AccountHolderDetails? = nil,
            accountHolderStatus: Adyen.Webhooks.Platforms.AccountHolderStatus? = nil,
            description: String? = nil,
            invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]? = nil,
            legalEntity: Adyen.Webhooks.Platforms.CreateAccountHolderResponse.LegalEntity? = nil,
            primaryCurrency: String? = nil,
            pspReference: String? = nil,
            resultCode: String? = nil,
            verification: Adyen.Webhooks.Platforms.KYCVerificationResult? = nil,
            verificationProfile: String? = nil
        ) {
            self.accountCode = accountCode
            self.accountHolderCode = accountHolderCode
            self.accountHolderDetails = accountHolderDetails
            self.accountHolderStatus = accountHolderStatus
            self.description = description
            self.invalidFields = invalidFields
            self.legalEntity = legalEntity
            self.primaryCurrency = primaryCurrency
            self.pspReference = pspReference
            self.resultCode = resultCode
            self.verification = verification
            self.verificationProfile = verificationProfile
        }
    }
}

extension Adyen.Webhooks.Platforms.CreateAccountHolderResponse.LegalEntity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Business": .business
            case "Individual": .individual
            case "NonProfit": .nonProfit
            case "Partnership": .partnership
            case "PublicCompany": .publicCompany
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "Business"
        case .individual: "Individual"
        case .nonProfit: "NonProfit"
        case .partnership: "Partnership"
        case .publicCompany: "PublicCompany"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.CreateAccountHolderResponse {
    public enum LegalEntity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case individual
        case nonProfit
        case partnership
        case publicCompany
        case other(String)
    }
}
