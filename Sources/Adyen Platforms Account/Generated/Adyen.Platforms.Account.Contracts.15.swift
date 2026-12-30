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
    public struct SuspendAccountHolder: SuspendAccountHolder.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsAccountContracts.API.SuspendAccountHolder.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.SuspendAccountHolderResponse>
        }
    }
}

extension AdyenPlatformsAccountContracts.API.SuspendAccountHolder: HTTP.Interface {}

extension AdyenPlatformsAccountContracts.API.SuspendAccountHolder.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Account/v6/suspendAccountHolder"
        HTTP.Body.json(AdyenPlatformsAccountContracts.API.SuspendAccountHolder.RequestValues.CallAsFunction.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Account.SuspendAccountHolderResponse.Codec>>, Adyen.Platforms.Account.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Account.SuspendAccountHolderResponse.coder)), or: Adyen.Platforms.Account.Failure.refusal)
    }
}

extension AdyenPlatformsAccountContracts.API.SuspendAccountHolder {
    public enum RequestValues {}
}

extension AdyenPlatformsAccountContracts.API.SuspendAccountHolder.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String

        public init(accountHolderCode: String) {
            self.accountHolderCode = accountHolderCode
        }
    }
}
