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
    public struct CheckAccountHolder: CheckAccountHolder.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsAccountContracts.API.CheckAccountHolder.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.GenericResponse>
        }
    }
}

extension AdyenPlatformsAccountContracts.API.CheckAccountHolder: HTTP.Interface {}

extension AdyenPlatformsAccountContracts.API.CheckAccountHolder.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Account/v6/checkAccountHolder"
        HTTP.Body.json(AdyenPlatformsAccountContracts.API.CheckAccountHolder.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Account.GenericResponse.Codec>>, Adyen.Platforms.Account.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Account.GenericResponse.coder)), or: Adyen.Platforms.Account.Failure.refusal)
    }
}

extension AdyenPlatformsAccountContracts.API.CheckAccountHolder {
    public enum RequestValues {}
}

extension AdyenPlatformsAccountContracts.API.CheckAccountHolder.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String
        @Named("accountStateType")
        public var accountStateType: AdyenPlatformsAccountContracts.API.CheckAccountHolder.RequestValues.CallAsFunction.AccountStateType
        public var tier: Int32

        public init(accountHolderCode: String, accountStateType: AdyenPlatformsAccountContracts.API.CheckAccountHolder.RequestValues.CallAsFunction.AccountStateType, tier: Int32) {
            self.accountHolderCode = accountHolderCode
            self.accountStateType = accountStateType
            self.tier = tier
        }
    }
}

extension AdyenPlatformsAccountContracts.API.CheckAccountHolder.RequestValues.CallAsFunction.AccountStateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LimitedPayout": .limitedPayout
            case "LimitedProcessing": .limitedProcessing
            case "LimitlessPayout": .limitlessPayout
            case "LimitlessProcessing": .limitlessProcessing
            case "Payout": .payout
            case "Processing": .processing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .limitedPayout: "LimitedPayout"
        case .limitedProcessing: "LimitedProcessing"
        case .limitlessPayout: "LimitlessPayout"
        case .limitlessProcessing: "LimitlessProcessing"
        case .payout: "Payout"
        case .processing: "Processing"
        case .other(let value): value
        }
    }
}

extension AdyenPlatformsAccountContracts.API.CheckAccountHolder.RequestValues.CallAsFunction {
    public enum AccountStateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case limitedPayout
        case limitedProcessing
        case limitlessPayout
        case limitlessProcessing
        case payout
        case processing
        case other(String)
    }
}
