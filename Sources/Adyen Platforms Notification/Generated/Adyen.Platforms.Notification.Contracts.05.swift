public import Adyen_Platforms_Notification_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AdyenPlatformsNotificationContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TestNotificationConfiguration: TestNotificationConfiguration.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AdyenPlatformsNotificationContracts.API.TestNotificationConfiguration.RequestValues.CallAsFunction
            ) async throws(Adyen.Platforms.Notification.Failure) -> Adyen.Platforms.Notification.TestNotificationConfigurationResponse
        }
    }
}

extension AdyenPlatformsNotificationContracts.API.TestNotificationConfiguration: HTTP.Interface {}

extension AdyenPlatformsNotificationContracts.API.TestNotificationConfiguration.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "cal/services/Notification/v6/testNotificationConfiguration"
        HTTP.Body.json(AdyenPlatformsNotificationContracts.API.TestNotificationConfiguration.RequestValues.CallAsFunction.self)
    }
}

extension AdyenPlatformsNotificationContracts.API.TestNotificationConfiguration {
    public enum RequestValues {}
}

extension AdyenPlatformsNotificationContracts.API.TestNotificationConfiguration.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("notificationId")
        public var notificationId: Int64
        @Named("eventTypes")
        public var eventTypes: [AdyenPlatformsNotificationContracts.API.TestNotificationConfiguration.RequestValues.CallAsFunction.EventTypes]?

        public init(notificationId: Int64, eventTypes: [AdyenPlatformsNotificationContracts.API.TestNotificationConfiguration.RequestValues.CallAsFunction.EventTypes]? = nil) {
            self.notificationId = notificationId
            self.eventTypes = eventTypes
        }
    }
}

extension AdyenPlatformsNotificationContracts.API.TestNotificationConfiguration.RequestValues.CallAsFunction.EventTypes {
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

extension AdyenPlatformsNotificationContracts.API.TestNotificationConfiguration.RequestValues.CallAsFunction {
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
