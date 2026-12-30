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
    public struct RefundFundsTransfer: RefundFundsTransfer.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsFundContracts.API.RefundFundsTransfer.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Fund.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Fund.RefundFundsTransferResponse>
        }
    }
}

extension AdyenPlatformsFundContracts.API.RefundFundsTransfer: HTTP.Interface {}

extension AdyenPlatformsFundContracts.API.RefundFundsTransfer.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Fund/v6/refundFundsTransfer"
        HTTP.Body.json(AdyenPlatformsFundContracts.API.RefundFundsTransfer.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Fund.RefundFundsTransferResponse.Codec>>, Adyen.Platforms.Fund.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Fund.RefundFundsTransferResponse.coder)), or: Adyen.Platforms.Fund.Failure.refusal)
    }
}

extension AdyenPlatformsFundContracts.API.RefundFundsTransfer {
    public enum RequestValues {}
}

extension AdyenPlatformsFundContracts.API.RefundFundsTransfer.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var amount: Adyen.Platforms.Fund.Amount
        @Named("originalReference")
        public var originalReference: String
        @Named("merchantReference")
        public var merchantReference: String?

        public init(amount: Adyen.Platforms.Fund.Amount, originalReference: String, merchantReference: String? = nil) {
            self.amount = amount
            self.originalReference = originalReference
            self.merchantReference = merchantReference
        }
    }
}
