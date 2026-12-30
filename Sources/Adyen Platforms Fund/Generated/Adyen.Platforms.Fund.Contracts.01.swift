public import Adyen_Platforms_Fund_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenPlatformsFundContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AccountHolderBalance: AccountHolderBalance.Interface, Sendable {
        public protocol Interface {
            func get(
                _ request: AdyenPlatformsFundContracts.API.AccountHolderBalance.Request.Get
            ) async throws(Adyen.Platforms.Fund.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Fund.AccountHolderBalanceResponse>
        }
    }
}

extension AdyenPlatformsFundContracts.API.AccountHolderBalance: HTTP.Interface {}

extension AdyenPlatformsFundContracts.API.AccountHolderBalance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Fund/v6/accountHolderBalance"
        HTTP.Body.json(AdyenPlatformsFundContracts.API.AccountHolderBalance.Request.Get.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Fund.AccountHolderBalanceResponse.Codec>>, Adyen.Platforms.Fund.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Fund.AccountHolderBalanceResponse.coder)), or: Adyen.Platforms.Fund.Failure.refusal)
    }
}

extension AdyenPlatformsFundContracts.API.AccountHolderBalance {
    public enum Request {}
}

extension AdyenPlatformsFundContracts.API.AccountHolderBalance.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String

        public init(accountHolderCode: String) {
            self.accountHolderCode = accountHolderCode
        }
    }
}
