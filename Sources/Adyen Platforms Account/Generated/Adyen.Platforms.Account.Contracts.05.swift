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
    public struct CreateAccount: CreateAccount.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.CreateAccountResponse>
        }
    }
}

extension AdyenPlatformsAccountContracts.API.CreateAccount: HTTP.Interface {}

extension AdyenPlatformsAccountContracts.API.CreateAccount.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Account/v6/createAccount"
        HTTP.Body.json(AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues.CallAsFunction.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Adyen.Platforms.Account.CreateAccountResponse.Codec>>, Adyen.Platforms.Account.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Adyen.Platforms.Account.CreateAccountResponse.coder)), or: Adyen.Platforms.Account.Failure.refusal)
    }
}

extension AdyenPlatformsAccountContracts.API.CreateAccount {
    public enum RequestValues {}
}

extension AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String
        @Named("bankAccountUUID")
        public var bankAccountUuid: String?
        public var description: String?
        public var metadata: [String: String]?
        @Named("payoutMethodCode")
        public var payoutMethodCode: String?
        @Named("payoutSchedule")
        public var payoutSchedule: AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues.CallAsFunction.PayoutSchedule?
        @Named("payoutScheduleReason")
        public var payoutScheduleReason: String?
        @Named("payoutSpeed")
        public var payoutSpeed: AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues.CallAsFunction.PayoutSpeed?

        public init(
            accountHolderCode: String,
            bankAccountUuid: String? = nil,
            description: String? = nil,
            metadata: [String: String]? = nil,
            payoutMethodCode: String? = nil,
            payoutSchedule: AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues.CallAsFunction.PayoutSchedule? = nil,
            payoutScheduleReason: String? = nil,
            payoutSpeed: AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues.CallAsFunction.PayoutSpeed? = nil
        ) {
            self.accountHolderCode = accountHolderCode
            self.bankAccountUuid = bankAccountUuid
            self.description = description
            self.metadata = metadata
            self.payoutMethodCode = payoutMethodCode
            self.payoutSchedule = payoutSchedule
            self.payoutScheduleReason = payoutScheduleReason
            self.payoutSpeed = payoutSpeed
        }
    }
}

extension AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues.CallAsFunction.PayoutSchedule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BIWEEKLY_ON_1ST_AND_15TH_AT_MIDNIGHT": .biweeklyOn1StAnd15ThAtMidnight
            case "DAILY": .daily
            case "DAILY_AU": .dailyAu
            case "DAILY_EU": .dailyEu
            case "DAILY_SG": .dailySg
            case "DAILY_US": .dailyUs
            case "HOLD": .hold
            case "MONTHLY": .monthly
            case "WEEKLY": .weekly
            case "WEEKLY_MON_TO_FRI_AU": .weeklyMonToFriAu
            case "WEEKLY_MON_TO_FRI_EU": .weeklyMonToFriEu
            case "WEEKLY_MON_TO_FRI_US": .weeklyMonToFriUs
            case "WEEKLY_ON_TUE_FRI_MIDNIGHT": .weeklyOnTueFriMidnight
            case "WEEKLY_SUN_TO_THU_AU": .weeklySunToThuAu
            case "WEEKLY_SUN_TO_THU_US": .weeklySunToThuUs
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .biweeklyOn1StAnd15ThAtMidnight: "BIWEEKLY_ON_1ST_AND_15TH_AT_MIDNIGHT"
        case .daily: "DAILY"
        case .dailyAu: "DAILY_AU"
        case .dailyEu: "DAILY_EU"
        case .dailySg: "DAILY_SG"
        case .dailyUs: "DAILY_US"
        case .hold: "HOLD"
        case .monthly: "MONTHLY"
        case .weekly: "WEEKLY"
        case .weeklyMonToFriAu: "WEEKLY_MON_TO_FRI_AU"
        case .weeklyMonToFriEu: "WEEKLY_MON_TO_FRI_EU"
        case .weeklyMonToFriUs: "WEEKLY_MON_TO_FRI_US"
        case .weeklyOnTueFriMidnight: "WEEKLY_ON_TUE_FRI_MIDNIGHT"
        case .weeklySunToThuAu: "WEEKLY_SUN_TO_THU_AU"
        case .weeklySunToThuUs: "WEEKLY_SUN_TO_THU_US"
        case .other(let value): value
        }
    }
}

extension AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues.CallAsFunction.PayoutSpeed {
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

extension AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues.CallAsFunction {
    public enum PayoutSchedule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case biweeklyOn1StAnd15ThAtMidnight
        case daily
        case dailyAu
        case dailyEu
        case dailySg
        case dailyUs
        case hold
        case monthly
        case weekly
        case weeklyMonToFriAu
        case weeklyMonToFriEu
        case weeklyMonToFriUs
        case weeklyOnTueFriMidnight
        case weeklySunToThuAu
        case weeklySunToThuUs
        case other(String)
    }
}

extension AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues.CallAsFunction {
    public enum PayoutSpeed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instant
        case sameDay
        case standard
        case other(String)
    }
}
