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
    public struct DeleteBankAccounts: DeleteBankAccounts.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsAccountContracts.API.DeleteBankAccounts.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.GenericResponse>
        }
    }
}

extension AdyenPlatformsAccountContracts.API.DeleteBankAccounts: HTTP.Interface {}

extension AdyenPlatformsAccountContracts.API.DeleteBankAccounts.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Account/v6/deleteBankAccounts"
        HTTP.Body.json(AdyenPlatformsAccountContracts.API.DeleteBankAccounts.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Account.GenericResponse.Codec>>, Adyen.Platforms.Account.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Account.GenericResponse.coder)), or: Adyen.Platforms.Account.Failure.refusal)
    }
}

extension AdyenPlatformsAccountContracts.API.DeleteBankAccounts {
    public enum RequestValues {}
}

extension AdyenPlatformsAccountContracts.API.DeleteBankAccounts.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String
        @Named("bankAccountUUIDs")
        public var bankAccountUuids: [String]

        public init(accountHolderCode: String, bankAccountUuids: [String]) {
            self.accountHolderCode = accountHolderCode
            self.bankAccountUuids = bankAccountUuids
        }
    }
}
