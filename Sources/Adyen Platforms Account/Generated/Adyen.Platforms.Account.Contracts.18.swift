public import Adyen_Platforms_Account_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenPlatformsAccountContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateAccountHolder: UpdateAccountHolder.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsAccountContracts.API.UpdateAccountHolder.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.UpdateAccountHolderResponse>
        }
    }
}

extension AdyenPlatformsAccountContracts.API.UpdateAccountHolder: HTTP.Interface {}

extension AdyenPlatformsAccountContracts.API.UpdateAccountHolder.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Account/v6/updateAccountHolder"
        HTTP.Body.json(AdyenPlatformsAccountContracts.API.UpdateAccountHolder.RequestValues.CallAsFunction.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Account.UpdateAccountHolderResponse.Codec>>, Adyen.Platforms.Account.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Account.UpdateAccountHolderResponse.coder)), or: Adyen.Platforms.Account.Failure.refusal)
    }
}

extension AdyenPlatformsAccountContracts.API.UpdateAccountHolder {
    public enum RequestValues {}
}

extension AdyenPlatformsAccountContracts.API.UpdateAccountHolder.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String
        @Named("accountHolderDetails")
        public var accountHolderDetails: Adyen.Platforms.Account.AccountHolderDetails?
        public var description: String?
        @Named("legalEntity")
        public var legalEntity: AdyenPlatformsAccountContracts.API.UpdateAccountHolder.RequestValues.CallAsFunction.LegalEntity?
        @Named("primaryCurrency")
        public var primaryCurrency: String?
        @Named("processingTier")
        public var processingTier: Int32?
        @Named("verificationProfile")
        public var verificationProfile: String?

        @inline(never)
        public init(
            accountHolderCode: String,
            accountHolderDetails: Adyen.Platforms.Account.AccountHolderDetails? = nil,
            description: String? = nil,
            legalEntity: AdyenPlatformsAccountContracts.API.UpdateAccountHolder.RequestValues.CallAsFunction.LegalEntity? = nil,
            primaryCurrency: String? = nil,
            processingTier: Int32? = nil,
            verificationProfile: String? = nil
        ) {
            self.accountHolderCode = accountHolderCode
            self.accountHolderDetails = accountHolderDetails
            self.description = description
            self.legalEntity = legalEntity
            self.primaryCurrency = primaryCurrency
            self.processingTier = processingTier
            self.verificationProfile = verificationProfile
        }
    }
}

extension AdyenPlatformsAccountContracts.API.UpdateAccountHolder.RequestValues.CallAsFunction.LegalEntity {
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

extension AdyenPlatformsAccountContracts.API.UpdateAccountHolder.RequestValues.CallAsFunction {
    public enum LegalEntity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case individual
        case nonProfit
        case partnership
        case publicCompany
        case other(String)
    }
}
