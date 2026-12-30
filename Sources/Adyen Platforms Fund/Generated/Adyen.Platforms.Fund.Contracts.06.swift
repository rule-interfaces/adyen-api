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
    public struct RefundNotPaidOutTransfers: RefundNotPaidOutTransfers.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsFundContracts.API.RefundNotPaidOutTransfers.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Fund.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Fund.RefundNotPaidOutTransfersResponse>
        }
    }
}

extension AdyenPlatformsFundContracts.API.RefundNotPaidOutTransfers: HTTP.Interface {}

extension AdyenPlatformsFundContracts.API.RefundNotPaidOutTransfers.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Fund/v6/refundNotPaidOutTransfers"
        HTTP.Body.json(AdyenPlatformsFundContracts.API.RefundNotPaidOutTransfers.RequestValues.CallAsFunction.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Fund.RefundNotPaidOutTransfersResponse.Codec>>, Adyen.Platforms.Fund.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Fund.RefundNotPaidOutTransfersResponse.coder)), or: Adyen.Platforms.Fund.Failure.refusal)
    }
}

extension AdyenPlatformsFundContracts.API.RefundNotPaidOutTransfers {
    public enum RequestValues {}
}

extension AdyenPlatformsFundContracts.API.RefundNotPaidOutTransfers.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String
        @Named("accountHolderCode")
        public var accountHolderCode: String

        public init(accountCode: String, accountHolderCode: String) {
            self.accountCode = accountCode
            self.accountHolderCode = accountHolderCode
        }
    }
}
