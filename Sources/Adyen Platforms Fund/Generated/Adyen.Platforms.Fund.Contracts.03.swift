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
    public struct DebitAccountHolder: DebitAccountHolder.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsFundContracts.API.DebitAccountHolder.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Fund.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Fund.DebitAccountHolderResponse>
        }
    }
}

extension AdyenPlatformsFundContracts.API.DebitAccountHolder: HTTP.Interface {}

extension AdyenPlatformsFundContracts.API.DebitAccountHolder.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Fund/v6/debitAccountHolder"
        HTTP.Body.json(AdyenPlatformsFundContracts.API.DebitAccountHolder.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Fund.DebitAccountHolderResponse.Codec>>, Adyen.Platforms.Fund.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Fund.DebitAccountHolderResponse.coder)), or: Adyen.Platforms.Fund.Failure.refusal)
    }
}

extension AdyenPlatformsFundContracts.API.DebitAccountHolder {
    public enum RequestValues {}
}

extension AdyenPlatformsFundContracts.API.DebitAccountHolder.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String
        public var amount: Adyen.Platforms.Fund.Amount
        @Named("bankAccountUUID")
        public var bankAccountUuid: String
        @Named("merchantAccount")
        public var merchantAccount: String
        public var splits: [Adyen.Platforms.Fund.Split]
        public var description: String?

        public init(
            accountHolderCode: String,
            amount: Adyen.Platforms.Fund.Amount,
            bankAccountUuid: String,
            merchantAccount: String,
            splits: [Adyen.Platforms.Fund.Split],
            description: String? = nil
        ) {
            self.accountHolderCode = accountHolderCode
            self.amount = amount
            self.bankAccountUuid = bankAccountUuid
            self.merchantAccount = merchantAccount
            self.splits = splits
            self.description = description
        }
    }
}
