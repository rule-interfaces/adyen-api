import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAccountResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String?
        @Named("accountHolderCode")
        public var accountHolderCode: String?
        @Named("bankAccountUUID")
        public var bankAccountUuid: String?
        public var description: String?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]?
        public var metadata: [String: String]?
        @Named("payoutMethodCode")
        public var payoutMethodCode: String?
        @Named("payoutSchedule")
        public var payoutSchedule: Adyen.Webhooks.Platforms.PayoutScheduleResponse?
        @Named("payoutSpeed")
        public var payoutSpeed: Adyen.Webhooks.Platforms.CreateAccountResponse.PayoutSpeed?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: String?
        public var status: Adyen.Webhooks.Platforms.CreateAccountResponse.Status?

        public init(
            accountCode: String? = nil,
            accountHolderCode: String? = nil,
            bankAccountUuid: String? = nil,
            description: String? = nil,
            invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]? = nil,
            metadata: [String: String]? = nil,
            payoutMethodCode: String? = nil,
            payoutSchedule: Adyen.Webhooks.Platforms.PayoutScheduleResponse? = nil,
            payoutSpeed: Adyen.Webhooks.Platforms.CreateAccountResponse.PayoutSpeed? = nil,
            pspReference: String? = nil,
            resultCode: String? = nil,
            status: Adyen.Webhooks.Platforms.CreateAccountResponse.Status? = nil
        ) {
            self.accountCode = accountCode
            self.accountHolderCode = accountHolderCode
            self.bankAccountUuid = bankAccountUuid
            self.description = description
            self.invalidFields = invalidFields
            self.metadata = metadata
            self.payoutMethodCode = payoutMethodCode
            self.payoutSchedule = payoutSchedule
            self.payoutSpeed = payoutSpeed
            self.pspReference = pspReference
            self.resultCode = resultCode
            self.status = status
        }
    }
}

extension Adyen.Webhooks.Platforms.CreateAccountResponse.PayoutSpeed {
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

extension Adyen.Webhooks.Platforms.CreateAccountResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Closed": .closed
            case "Inactive": .inactive
            case "Suspended": .suspended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .closed: "Closed"
        case .inactive: "Inactive"
        case .suspended: "Suspended"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.CreateAccountResponse {
    public enum PayoutSpeed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instant
        case sameDay
        case standard
        case other(String)
    }
}

extension Adyen.Webhooks.Platforms.CreateAccountResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case closed
        case inactive
        case suspended
        case other(String)
    }
}
