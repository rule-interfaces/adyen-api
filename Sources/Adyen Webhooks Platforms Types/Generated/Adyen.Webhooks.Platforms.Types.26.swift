import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderPayoutNotificationContent: Hashable, Sendable, JSON.Coded {
        @Named("accountCode")
        public var accountCode: String?
        @Named("accountHolderCode")
        public var accountHolderCode: String?
        public var amounts: [Adyen.Webhooks.Platforms.Amount]?
        @Named("bankAccountDetail")
        public var bankAccountDetail: Adyen.Webhooks.Platforms.BankAccountDetail?
        public var description: String?
        @Named("estimatedArrivalDate")
        public var estimatedArrivalDate: Adyen.Webhooks.Platforms.LocalDate?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]?
        @Named("merchantReference")
        public var merchantReference: String?
        @Named("originalPspReference")
        public var originalPspReference: String?
        @Named("payoutAccountCountry")
        public var payoutAccountCountry: String?
        @Named("payoutAccountNumber")
        public var payoutAccountNumber: String?
        @Named("payoutBalanceAccountId")
        public var payoutBalanceAccountId: String?
        @Named("payoutBankName")
        public var payoutBankName: String?
        @Named("payoutBranchCode")
        public var payoutBranchCode: String?
        @Named("payoutReference")
        public var payoutReference: Int64?
        @Named("payoutSpeed")
        public var payoutSpeed: Adyen.Webhooks.Platforms.AccountHolderPayoutNotificationContent.PayoutSpeed?
        public var status: Adyen.Webhooks.Platforms.OperationStatus?

        @inline(never)
        public init(
            accountCode: String? = nil,
            accountHolderCode: String? = nil,
            amounts: [Adyen.Webhooks.Platforms.Amount]? = nil,
            bankAccountDetail: Adyen.Webhooks.Platforms.BankAccountDetail? = nil,
            description: String? = nil,
            estimatedArrivalDate: Adyen.Webhooks.Platforms.LocalDate? = nil,
            invalidFields: [Adyen.Webhooks.Platforms.ErrorFieldType]? = nil,
            merchantReference: String? = nil,
            originalPspReference: String? = nil,
            payoutAccountCountry: String? = nil,
            payoutAccountNumber: String? = nil,
            payoutBalanceAccountId: String? = nil,
            payoutBankName: String? = nil,
            payoutBranchCode: String? = nil,
            payoutReference: Int64? = nil,
            payoutSpeed: Adyen.Webhooks.Platforms.AccountHolderPayoutNotificationContent.PayoutSpeed? = nil,
            status: Adyen.Webhooks.Platforms.OperationStatus? = nil
        ) {
            self.accountCode = accountCode
            self.accountHolderCode = accountHolderCode
            self.amounts = amounts
            self.bankAccountDetail = bankAccountDetail
            self.description = description
            self.estimatedArrivalDate = estimatedArrivalDate
            self.invalidFields = invalidFields
            self.merchantReference = merchantReference
            self.originalPspReference = originalPspReference
            self.payoutAccountCountry = payoutAccountCountry
            self.payoutAccountNumber = payoutAccountNumber
            self.payoutBalanceAccountId = payoutBalanceAccountId
            self.payoutBankName = payoutBankName
            self.payoutBranchCode = payoutBranchCode
            self.payoutReference = payoutReference
            self.payoutSpeed = payoutSpeed
            self.status = status
        }
    }
}

extension Adyen.Webhooks.Platforms.AccountHolderPayoutNotificationContent.PayoutSpeed {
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

extension Adyen.Webhooks.Platforms.AccountHolderPayoutNotificationContent {
    public enum PayoutSpeed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instant
        case sameDay
        case standard
        case other(String)
    }
}
