import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Account {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountModel: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String?
        @Named("bankAccountUUID")
        public var bankAccountUuid: String?
        @Named("beneficiaryAccount")
        public var beneficiaryAccount: String?
        @Named("beneficiaryMerchantReference")
        public var beneficiaryMerchantReference: String?
        public var description: String?
        public var metadata: [String: String]?
        @Named("payoutMethodCode")
        public var payoutMethodCode: String?
        @Named("payoutSchedule")
        public var payoutSchedule: Adyen.Platforms.Account.PayoutScheduleResponse?
        @Named("payoutSpeed")
        public var payoutSpeed: Adyen.Platforms.Account.AccountModel.PayoutSpeed?
        public var status: String?

        public init(
            accountCode: String? = nil,
            bankAccountUuid: String? = nil,
            beneficiaryAccount: String? = nil,
            beneficiaryMerchantReference: String? = nil,
            description: String? = nil,
            metadata: [String: String]? = nil,
            payoutMethodCode: String? = nil,
            payoutSchedule: Adyen.Platforms.Account.PayoutScheduleResponse? = nil,
            payoutSpeed: Adyen.Platforms.Account.AccountModel.PayoutSpeed? = nil,
            status: String? = nil
        ) {
            self.accountCode = accountCode
            self.bankAccountUuid = bankAccountUuid
            self.beneficiaryAccount = beneficiaryAccount
            self.beneficiaryMerchantReference = beneficiaryMerchantReference
            self.description = description
            self.metadata = metadata
            self.payoutMethodCode = payoutMethodCode
            self.payoutSchedule = payoutSchedule
            self.payoutSpeed = payoutSpeed
            self.status = status
        }
    }
}

extension Adyen.Platforms.Account.AccountModel.PayoutSpeed {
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

extension Adyen.Platforms.Account.AccountModel {
    public enum PayoutSpeed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instant
        case sameDay
        case standard
        case other(String)
    }
}
