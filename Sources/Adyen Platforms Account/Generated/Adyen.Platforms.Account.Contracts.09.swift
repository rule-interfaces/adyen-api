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
    public struct DeletePayoutMethods: DeletePayoutMethods.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsAccountContracts.API.DeletePayoutMethods.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.GenericResponse>
        }
    }
}

extension AdyenPlatformsAccountContracts.API.DeletePayoutMethods: HTTP.Interface {}

extension AdyenPlatformsAccountContracts.API.DeletePayoutMethods.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Account/v6/deletePayoutMethods"
        HTTP.Body.json(AdyenPlatformsAccountContracts.API.DeletePayoutMethods.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Account.GenericResponse.Codec>>, Adyen.Platforms.Account.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Account.GenericResponse.coder)), or: Adyen.Platforms.Account.Failure.refusal)
    }
}

extension AdyenPlatformsAccountContracts.API.DeletePayoutMethods {
    public enum RequestValues {}
}

extension AdyenPlatformsAccountContracts.API.DeletePayoutMethods.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String
        @Named("payoutMethodCodes")
        public var payoutMethodCodes: [String]

        public init(accountHolderCode: String, payoutMethodCodes: [String]) {
            self.accountHolderCode = accountHolderCode
            self.payoutMethodCodes = payoutMethodCodes
        }
    }
}
