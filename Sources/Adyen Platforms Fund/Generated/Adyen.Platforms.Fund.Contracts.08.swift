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
    public struct TransferFunds: TransferFunds.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsFundContracts.API.TransferFunds.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Fund.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Fund.TransferFundsResponse>
        }
    }
}

extension AdyenPlatformsFundContracts.API.TransferFunds: HTTP.Interface {}

extension AdyenPlatformsFundContracts.API.TransferFunds.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Fund/v6/transferFunds"
        HTTP.Body.json(AdyenPlatformsFundContracts.API.TransferFunds.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Fund.TransferFundsResponse.Codec>>, Adyen.Platforms.Fund.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Fund.TransferFundsResponse.coder)), or: Adyen.Platforms.Fund.Failure.refusal)
    }
}

extension AdyenPlatformsFundContracts.API.TransferFunds {
    public enum RequestValues {}
}

extension AdyenPlatformsFundContracts.API.TransferFunds.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Platforms.Fund.Amount
        @Named("destinationAccountCode")
        public var destinationAccountCode: String
        @Named("sourceAccountCode")
        public var sourceAccountCode: String
        @Named("transferCode")
        public var transferCode: String
        @Named("merchantReference")
        public var merchantReference: String?

        public init(amount: Adyen.Platforms.Fund.Amount, destinationAccountCode: String, sourceAccountCode: String, transferCode: String, merchantReference: String? = nil) {
            self.amount = amount
            self.destinationAccountCode = destinationAccountCode
            self.sourceAccountCode = sourceAccountCode
            self.transferCode = transferCode
            self.merchantReference = merchantReference
        }
    }
}
