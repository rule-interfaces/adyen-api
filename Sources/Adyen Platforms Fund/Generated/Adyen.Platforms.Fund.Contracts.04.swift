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
    public struct PayoutAccountHolder: PayoutAccountHolder.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsFundContracts.API.PayoutAccountHolder.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Fund.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Fund.PayoutAccountHolderResponse>
        }
    }
}

extension AdyenPlatformsFundContracts.API.PayoutAccountHolder: HTTP.Interface {}

extension AdyenPlatformsFundContracts.API.PayoutAccountHolder.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Fund/v6/payoutAccountHolder"
        HTTP.Body.json(AdyenPlatformsFundContracts.API.PayoutAccountHolder.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Fund.PayoutAccountHolderResponse.Codec>>, Adyen.Platforms.Fund.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Fund.PayoutAccountHolderResponse.coder)), or: Adyen.Platforms.Fund.Failure.refusal)
    }
}

extension AdyenPlatformsFundContracts.API.PayoutAccountHolder {
    public enum RequestValues {}
}

extension AdyenPlatformsFundContracts.API.PayoutAccountHolder.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String
        @Named("accountHolderCode")
        public var accountHolderCode: String
        public var amount: Adyen.Platforms.Fund.Amount?
        @Named("bankAccountUUID")
        public var bankAccountUuid: String?
        public var description: String?
        @Named("merchantReference")
        public var merchantReference: String?
        @Named("payoutMethodCode")
        public var payoutMethodCode: String?
        @Named("payoutSpeed")
        public var payoutSpeed: AdyenPlatformsFundContracts.API.PayoutAccountHolder.RequestValues.CallAsFunction.PayoutSpeed?

        public init(
            accountCode: String,
            accountHolderCode: String,
            amount: Adyen.Platforms.Fund.Amount? = nil,
            bankAccountUuid: String? = nil,
            description: String? = nil,
            merchantReference: String? = nil,
            payoutMethodCode: String? = nil,
            payoutSpeed: AdyenPlatformsFundContracts.API.PayoutAccountHolder.RequestValues.CallAsFunction.PayoutSpeed? = nil
        ) {
            self.accountCode = accountCode
            self.accountHolderCode = accountHolderCode
            self.amount = amount
            self.bankAccountUuid = bankAccountUuid
            self.description = description
            self.merchantReference = merchantReference
            self.payoutMethodCode = payoutMethodCode
            self.payoutSpeed = payoutSpeed
        }
    }
}

extension AdyenPlatformsFundContracts.API.PayoutAccountHolder.RequestValues.CallAsFunction.PayoutSpeed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INSTANT": .instant
            case "SAME_DAY": .sameDay
            case "STANDARD": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instant: "INSTANT"
        case .sameDay: "SAME_DAY"
        case .standard: "STANDARD"
        case .other(let value): value
        }
    }
}

extension AdyenPlatformsFundContracts.API.PayoutAccountHolder.RequestValues.CallAsFunction {
    public enum PayoutSpeed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instant
        case sameDay
        case standard
        case other(String)
    }
}
