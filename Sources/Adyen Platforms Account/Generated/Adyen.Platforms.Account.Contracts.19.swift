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
    public struct UpdateAccountHolderState: UpdateAccountHolderState.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsAccountContracts.API.UpdateAccountHolderState.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.GetAccountHolderStatusResponse>
        }
    }
}

extension AdyenPlatformsAccountContracts.API.UpdateAccountHolderState: HTTP.Interface {}

extension AdyenPlatformsAccountContracts.API.UpdateAccountHolderState.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Account/v6/updateAccountHolderState"
        HTTP.Body.json(AdyenPlatformsAccountContracts.API.UpdateAccountHolderState.RequestValues.CallAsFunction.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Account.GetAccountHolderStatusResponse.Codec>>, Adyen.Platforms.Account.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Account.GetAccountHolderStatusResponse.coder)), or: Adyen.Platforms.Account.Failure.refusal)
    }
}

extension AdyenPlatformsAccountContracts.API.UpdateAccountHolderState {
    public enum RequestValues {}
}

extension AdyenPlatformsAccountContracts.API.UpdateAccountHolderState.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String
        public var disable: Bool
        @Named("stateType")
        public var stateType: AdyenPlatformsAccountContracts.API.UpdateAccountHolderState.RequestValues.CallAsFunction.StateType
        public var reason: String?

        public init(accountHolderCode: String, disable: Bool, stateType: AdyenPlatformsAccountContracts.API.UpdateAccountHolderState.RequestValues.CallAsFunction.StateType, reason: String? = nil) {
            self.accountHolderCode = accountHolderCode
            self.disable = disable
            self.stateType = stateType
            self.reason = reason
        }
    }
}

extension AdyenPlatformsAccountContracts.API.UpdateAccountHolderState.RequestValues.CallAsFunction.StateType {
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

extension AdyenPlatformsAccountContracts.API.UpdateAccountHolderState.RequestValues.CallAsFunction {
    public enum StateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case limitedPayout
        case limitedProcessing
        case limitlessPayout
        case limitlessProcessing
        case payout
        case processing
        case other(String)
    }
}
