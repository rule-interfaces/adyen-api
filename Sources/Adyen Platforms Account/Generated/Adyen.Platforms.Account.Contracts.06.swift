public import Adyen_Platforms_Account_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenPlatformsAccountContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateAccountHolder: CreateAccountHolder.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsAccountContracts.API.CreateAccountHolder.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.CreateAccountHolderResponse
        }
    }
}

extension AdyenPlatformsAccountContracts.API.CreateAccountHolder: HTTP.Interface {}

extension AdyenPlatformsAccountContracts.API.CreateAccountHolder.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Account/v6/createAccountHolder"
        HTTP.Body.json(AdyenPlatformsAccountContracts.API.CreateAccountHolder.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPlatformsAccountContracts.API.CreateAccountHolder {
    public enum RequestValues {}
}

extension AdyenPlatformsAccountContracts.API.CreateAccountHolder.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String
        @Named("accountHolderDetails")
        public var accountHolderDetails: Adyen.Platforms.Account.AccountHolderDetails
        @Named("legalEntity")
        public var legalEntity: AdyenPlatformsAccountContracts.API.CreateAccountHolder.RequestValues.CallAsFunction.LegalEntity
        @Named("createDefaultAccount")
        public var createDefaultAccount: Bool?
        public var description: String?
        @Named("primaryCurrency")
        public var primaryCurrency: String?
        @Named("processingTier")
        public var processingTier: Int32?
        @Named("verificationProfile")
        public var verificationProfile: String?

        @inline(never)
        public init(
            accountHolderCode: String,
            accountHolderDetails: Adyen.Platforms.Account.AccountHolderDetails,
            legalEntity: AdyenPlatformsAccountContracts.API.CreateAccountHolder.RequestValues.CallAsFunction.LegalEntity,
            createDefaultAccount: Bool? = nil,
            description: String? = nil,
            primaryCurrency: String? = nil,
            processingTier: Int32? = nil,
            verificationProfile: String? = nil
        ) {
            self.accountHolderCode = accountHolderCode
            self.accountHolderDetails = accountHolderDetails
            self.legalEntity = legalEntity
            self.createDefaultAccount = createDefaultAccount
            self.description = description
            self.primaryCurrency = primaryCurrency
            self.processingTier = processingTier
            self.verificationProfile = verificationProfile
        }
    }
}

extension AdyenPlatformsAccountContracts.API.CreateAccountHolder.RequestValues.CallAsFunction.LegalEntity {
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

extension AdyenPlatformsAccountContracts.API.CreateAccountHolder.RequestValues.CallAsFunction {
    public enum LegalEntity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case individual
        case nonProfit
        case partnership
        case publicCompany
        case other(String)
    }
}
