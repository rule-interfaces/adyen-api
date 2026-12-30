public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountHolderResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String?
        @Named("accountHolderDetails")
        public var accountHolderDetails: Adyen.Platforms.Account.AccountHolderDetails?
        @Named("accountHolderStatus")
        public var accountHolderStatus: Adyen.Platforms.Account.AccountHolderStatus?
        public var accounts: [Adyen.Platforms.Account.AccountModel]?
        public var description: String?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Platforms.Account.ErrorFieldType]?
        @Named("legalEntity")
        public var legalEntity: Adyen.Platforms.Account.GetAccountHolderResponse.LegalEntity?
        @Named("migrationData")
        public var migrationData: Adyen.Platforms.Account.MigrationData?
        @Named("primaryCurrency")
        public var primaryCurrency: String?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: String?
        @Named("systemUpToDateTime")
        public var systemUpToDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var verification: Adyen.Platforms.Account.KYCVerificationResult?
        @Named("verificationProfile")
        public var verificationProfile: String?

        @inline(never)
        public init(
            accountHolderCode: String? = nil,
            accountHolderDetails: Adyen.Platforms.Account.AccountHolderDetails? = nil,
            accountHolderStatus: Adyen.Platforms.Account.AccountHolderStatus? = nil,
            accounts: [Adyen.Platforms.Account.AccountModel]? = nil,
            description: String? = nil,
            invalidFields: [Adyen.Platforms.Account.ErrorFieldType]? = nil,
            legalEntity: Adyen.Platforms.Account.GetAccountHolderResponse.LegalEntity? = nil,
            migrationData: Adyen.Platforms.Account.MigrationData? = nil,
            primaryCurrency: String? = nil,
            pspReference: String? = nil,
            resultCode: String? = nil,
            systemUpToDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            verification: Adyen.Platforms.Account.KYCVerificationResult? = nil,
            verificationProfile: String? = nil
        ) {
            self.accountHolderCode = accountHolderCode
            self.accountHolderDetails = accountHolderDetails
            self.accountHolderStatus = accountHolderStatus
            self.accounts = accounts
            self.description = description
            self.invalidFields = invalidFields
            self.legalEntity = legalEntity
            self.migrationData = migrationData
            self.primaryCurrency = primaryCurrency
            self.pspReference = pspReference
            self.resultCode = resultCode
            self.systemUpToDateTime = systemUpToDateTime
            self.verification = verification
            self.verificationProfile = verificationProfile
        }
    }
}

extension Adyen.Platforms.Account.GetAccountHolderResponse.LegalEntity {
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

extension Adyen.Platforms.Account.GetAccountHolderResponse {
    public enum LegalEntity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case individual
        case nonProfit
        case partnership
        case publicCompany
        case other(String)
    }
}
