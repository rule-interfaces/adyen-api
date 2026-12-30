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
    public struct UpdateAccount: UpdateAccount.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsAccountContracts.API.UpdateAccount.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.UpdateAccountResponse>
        }
    }
}

extension AdyenPlatformsAccountContracts.API.UpdateAccount: HTTP.Interface {}

extension AdyenPlatformsAccountContracts.API.UpdateAccount.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Account/v6/updateAccount"
        HTTP.Body.json(AdyenPlatformsAccountContracts.API.UpdateAccount.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Account.UpdateAccountResponse.Codec>>, Adyen.Platforms.Account.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Account.UpdateAccountResponse.coder)), or: Adyen.Platforms.Account.Failure.refusal)
    }
}

extension AdyenPlatformsAccountContracts.API.UpdateAccount {
    public enum RequestValues {}
}

extension AdyenPlatformsAccountContracts.API.UpdateAccount.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String
        @Named("bankAccountUUID")
        public var bankAccountUuid: String?
        public var description: String?
        public var metadata: [String: String]?
        @Named("payoutMethodCode")
        public var payoutMethodCode: String?
        @Named("payoutSchedule")
        public var payoutSchedule: Adyen.Platforms.Account.UpdatePayoutScheduleRequest?
        @Named("payoutSpeed")
        public var payoutSpeed: AdyenPlatformsAccountContracts.API.UpdateAccount.RequestValues.CallAsFunction.PayoutSpeed?

        public init(
            accountCode: String,
            bankAccountUuid: String? = nil,
            description: String? = nil,
            metadata: [String: String]? = nil,
            payoutMethodCode: String? = nil,
            payoutSchedule: Adyen.Platforms.Account.UpdatePayoutScheduleRequest? = nil,
            payoutSpeed: AdyenPlatformsAccountContracts.API.UpdateAccount.RequestValues.CallAsFunction.PayoutSpeed? = nil
        ) {
            self.accountCode = accountCode
            self.bankAccountUuid = bankAccountUuid
            self.description = description
            self.metadata = metadata
            self.payoutMethodCode = payoutMethodCode
            self.payoutSchedule = payoutSchedule
            self.payoutSpeed = payoutSpeed
        }
    }
}

extension AdyenPlatformsAccountContracts.API.UpdateAccount.RequestValues.CallAsFunction.PayoutSpeed {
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

extension AdyenPlatformsAccountContracts.API.UpdateAccount.RequestValues.CallAsFunction {
    public enum PayoutSpeed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instant
        case sameDay
        case standard
        case other(String)
    }
}
