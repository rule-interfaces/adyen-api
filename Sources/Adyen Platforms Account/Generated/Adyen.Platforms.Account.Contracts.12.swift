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
    public struct GetAccountHolder: GetAccountHolder.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsAccountContracts.API.GetAccountHolder.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.GetAccountHolderResponse>
        }
    }
}

extension AdyenPlatformsAccountContracts.API.GetAccountHolder: HTTP.Interface {}

extension AdyenPlatformsAccountContracts.API.GetAccountHolder.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Account/v6/getAccountHolder"
        HTTP.Body.json(AdyenPlatformsAccountContracts.API.GetAccountHolder.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Account.GetAccountHolderResponse.Codec>>, Adyen.Platforms.Account.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Account.GetAccountHolderResponse.coder)), or: Adyen.Platforms.Account.Failure.refusal)
    }
}

extension AdyenPlatformsAccountContracts.API.GetAccountHolder {
    public enum RequestValues {}
}

extension AdyenPlatformsAccountContracts.API.GetAccountHolder.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String?
        @Named("accountHolderCode")
        public var accountHolderCode: String?
        @Named("showDetails")
        public var showDetails: Bool?

        public init(accountCode: String? = nil, accountHolderCode: String? = nil, showDetails: Bool? = nil) {
            self.accountCode = accountCode
            self.accountHolderCode = accountHolderCode
            self.showDetails = showDetails
        }
    }
}
