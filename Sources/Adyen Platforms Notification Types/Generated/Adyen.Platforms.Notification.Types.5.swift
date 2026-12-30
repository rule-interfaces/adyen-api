import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Platforms.Notification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestNotificationConfigurationResponse: Hashable, Sendable, JSON.Coded {
        @Named("notificationId")
        public var notificationId: Int64
        @Named("errorMessages")
        public var errorMessages: [String]?
        @Named("eventTypes")
        public var eventTypes: [Adyen.Platforms.Notification.TestNotificationConfigurationResponse.EventTypes]?
        @Named("exchangeMessages")
        public var exchangeMessages: [Adyen.Platforms.Notification.ExchangeMessage]?
        @Named("invalidFields")
        public var invalidFields: [Adyen.Platforms.Notification.ErrorFieldType]?
        @Named("okMessages")
        public var okMessages: [String]?
        @Named("pspReference")
        public var pspReference: String?
        @Named("resultCode")
        public var resultCode: String?

        public init(
            notificationId: Int64,
            errorMessages: [String]? = nil,
            eventTypes: [Adyen.Platforms.Notification.TestNotificationConfigurationResponse.EventTypes]? = nil,
            exchangeMessages: [Adyen.Platforms.Notification.ExchangeMessage]? = nil,
            invalidFields: [Adyen.Platforms.Notification.ErrorFieldType]? = nil,
            okMessages: [String]? = nil,
            pspReference: String? = nil,
            resultCode: String? = nil
        ) {
            self.notificationId = notificationId
            self.errorMessages = errorMessages
            self.eventTypes = eventTypes
            self.exchangeMessages = exchangeMessages
            self.invalidFields = invalidFields
            self.okMessages = okMessages
            self.pspReference = pspReference
            self.resultCode = resultCode
        }
    }
}

extension Adyen.Platforms.Notification.TestNotificationConfigurationResponse.EventTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOUNT_CLOSED": .accountClosed
            case "ACCOUNT_CREATED": .accountCreated
            case "ACCOUNT_FUNDS_BELOW_THRESHOLD": .accountFundsBelowThreshold
            case "ACCOUNT_HOLDER_CREATED": .accountHolderCreated
            case "ACCOUNT_HOLDER_LIMIT_REACHED": .accountHolderLimitReached
            case "ACCOUNT_HOLDER_MIGRATED": .accountHolderMigrated
            case "ACCOUNT_HOLDER_PAYOUT": .accountHolderPayout
            case "ACCOUNT_HOLDER_STATUS_CHANGE": .accountHolderStatusChange
            case "ACCOUNT_HOLDER_STORE_STATUS_CHANGE": .accountHolderStoreStatusChange
            case "ACCOUNT_HOLDER_UPCOMING_DEADLINE": .accountHolderUpcomingDeadline
            case "ACCOUNT_HOLDER_UPDATED": .accountHolderUpdated
            case "ACCOUNT_HOLDER_VERIFICATION": .accountHolderVerification
            case "ACCOUNT_UPDATED": .accountUpdated
            case "BENEFICIARY_SETUP": .beneficiarySetup
            case "COMPENSATE_NEGATIVE_BALANCE": .compensateNegativeBalance
            case "DIRECT_DEBIT_INITIATED": .directDebitInitiated
            case "FUNDS_MIGRATED": .fundsMigrated
            case "PAYMENT_FAILURE": .paymentFailure
            case "PENDING_CREDIT": .pendingCredit
            case "REFUND_FUNDS_TRANSFER": .refundFundsTransfer
            case "REPORT_AVAILABLE": .reportAvailable
            case "SCHEDULED_REFUNDS": .scheduledRefunds
            case "SCORE_SIGNAL_TRIGGERED": .scoreSignalTriggered
            case "TRANSFER_FUNDS": .transferFunds
            case "TRANSFER_NOT_PAIDOUT_TRANSFERS": .transferNotPaidoutTransfers
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accountClosed: "ACCOUNT_CLOSED"
        case .accountCreated: "ACCOUNT_CREATED"
        case .accountFundsBelowThreshold: "ACCOUNT_FUNDS_BELOW_THRESHOLD"
        case .accountHolderCreated: "ACCOUNT_HOLDER_CREATED"
        case .accountHolderLimitReached: "ACCOUNT_HOLDER_LIMIT_REACHED"
        case .accountHolderMigrated: "ACCOUNT_HOLDER_MIGRATED"
        case .accountHolderPayout: "ACCOUNT_HOLDER_PAYOUT"
        case .accountHolderStatusChange: "ACCOUNT_HOLDER_STATUS_CHANGE"
        case .accountHolderStoreStatusChange: "ACCOUNT_HOLDER_STORE_STATUS_CHANGE"
        case .accountHolderUpcomingDeadline: "ACCOUNT_HOLDER_UPCOMING_DEADLINE"
        case .accountHolderUpdated: "ACCOUNT_HOLDER_UPDATED"
        case .accountHolderVerification: "ACCOUNT_HOLDER_VERIFICATION"
        case .accountUpdated: "ACCOUNT_UPDATED"
        case .beneficiarySetup: "BENEFICIARY_SETUP"
        case .compensateNegativeBalance: "COMPENSATE_NEGATIVE_BALANCE"
        case .directDebitInitiated: "DIRECT_DEBIT_INITIATED"
        case .fundsMigrated: "FUNDS_MIGRATED"
        case .paymentFailure: "PAYMENT_FAILURE"
        case .pendingCredit: "PENDING_CREDIT"
        case .refundFundsTransfer: "REFUND_FUNDS_TRANSFER"
        case .reportAvailable: "REPORT_AVAILABLE"
        case .scheduledRefunds: "SCHEDULED_REFUNDS"
        case .scoreSignalTriggered: "SCORE_SIGNAL_TRIGGERED"
        case .transferFunds: "TRANSFER_FUNDS"
        case .transferNotPaidoutTransfers: "TRANSFER_NOT_PAIDOUT_TRANSFERS"
        case .other(let value): value
        }
    }
}

extension Adyen.Platforms.Notification.TestNotificationConfigurationResponse {
    public enum EventTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accountClosed
        case accountCreated
        case accountFundsBelowThreshold
        case accountHolderCreated
        case accountHolderLimitReached
        case accountHolderMigrated
        case accountHolderPayout
        case accountHolderStatusChange
        case accountHolderStoreStatusChange
        case accountHolderUpcomingDeadline
        case accountHolderUpdated
        case accountHolderVerification
        case accountUpdated
        case beneficiarySetup
        case compensateNegativeBalance
        case directDebitInitiated
        case fundsMigrated
        case paymentFailure
        case pendingCredit
        case refundFundsTransfer
        case reportAvailable
        case scheduledRefunds
        case scoreSignalTriggered
        case transferFunds
        case transferNotPaidoutTransfers
        case other(String)
    }
}
