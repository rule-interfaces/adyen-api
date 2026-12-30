public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountHolderUpcomingDeadlineNotificationContent: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderCode")
        public var accountHolderCode: String?
        public var event: Adyen.Webhooks.Platforms.AccountHolderUpcomingDeadlineNotificationContent.Event?
        @Named("executionDate")
        public var executionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var reason: String?

        public init(
            accountHolderCode: String? = nil,
            event: Adyen.Webhooks.Platforms.AccountHolderUpcomingDeadlineNotificationContent.Event? = nil,
            executionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reason: String? = nil
        ) {
            self.accountHolderCode = accountHolderCode
            self.event = event
            self.executionDate = executionDate
            self.reason = reason
        }
    }
}

extension Adyen.Webhooks.Platforms.AccountHolderUpcomingDeadlineNotificationContent.Event {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AccessPii": .accessPii
            case "ApiTierUpdate": .apiTierUpdate
            case "CloseAccount": .closeAccount
            case "CloseStores": .closeStores
            case "DeleteBalanceAccounts": .deleteBalanceAccounts
            case "DeleteBankAccounts": .deleteBankAccounts
            case "DeleteLegalArrangements": .deleteLegalArrangements
            case "DeleteLiableBankAccount": .deleteLiableBankAccount
            case "DeletePayoutMethods": .deletePayoutMethods
            case "DeleteShareholders": .deleteShareholders
            case "DeleteShareholdersNoKyc": .deleteShareholdersNoKyc
            case "DeleteSignatories": .deleteSignatories
            case "DeleteUnusedAccount": .deleteUnusedAccount
            case "InactivateAccount": .inactivateAccount
            case "KYCDeadlineExtension": .kycDeadlineExtension
            case "MigrateAccountToBP": .migrateAccountToBp
            case "RecalculateAccountStatusAndProcessingTier": .recalculateAccountStatusAndProcessingTier
            case "RefundNotPaidOutTransfers": .refundNotPaidOutTransfers
            case "ResolveEvents": .resolveEvents
            case "SaveAccountHolder": .saveAccountHolder
            case "SaveKYCCheckStatus": .saveKycCheckStatus
            case "SuspendAccount": .suspendAccount
            case "UnSuspendAccount": .unSuspendAccount
            case "UpdateAccountHolderState": .updateAccountHolderState
            case "Verification": .verification
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessPii: "AccessPii"
        case .apiTierUpdate: "ApiTierUpdate"
        case .closeAccount: "CloseAccount"
        case .closeStores: "CloseStores"
        case .deleteBalanceAccounts: "DeleteBalanceAccounts"
        case .deleteBankAccounts: "DeleteBankAccounts"
        case .deleteLegalArrangements: "DeleteLegalArrangements"
        case .deleteLiableBankAccount: "DeleteLiableBankAccount"
        case .deletePayoutMethods: "DeletePayoutMethods"
        case .deleteShareholders: "DeleteShareholders"
        case .deleteShareholdersNoKyc: "DeleteShareholdersNoKyc"
        case .deleteSignatories: "DeleteSignatories"
        case .deleteUnusedAccount: "DeleteUnusedAccount"
        case .inactivateAccount: "InactivateAccount"
        case .kycDeadlineExtension: "KYCDeadlineExtension"
        case .migrateAccountToBp: "MigrateAccountToBP"
        case .recalculateAccountStatusAndProcessingTier: "RecalculateAccountStatusAndProcessingTier"
        case .refundNotPaidOutTransfers: "RefundNotPaidOutTransfers"
        case .resolveEvents: "ResolveEvents"
        case .saveAccountHolder: "SaveAccountHolder"
        case .saveKycCheckStatus: "SaveKYCCheckStatus"
        case .suspendAccount: "SuspendAccount"
        case .unSuspendAccount: "UnSuspendAccount"
        case .updateAccountHolderState: "UpdateAccountHolderState"
        case .verification: "Verification"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Platforms.AccountHolderUpcomingDeadlineNotificationContent {
    public enum Event: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessPii
        case apiTierUpdate
        case closeAccount
        case closeStores
        case deleteBalanceAccounts
        case deleteBankAccounts
        case deleteLegalArrangements
        case deleteLiableBankAccount
        case deletePayoutMethods
        case deleteShareholders
        case deleteShareholdersNoKyc
        case deleteSignatories
        case deleteUnusedAccount
        case inactivateAccount
        case kycDeadlineExtension
        case migrateAccountToBp
        case recalculateAccountStatusAndProcessingTier
        case refundNotPaidOutTransfers
        case resolveEvents
        case saveAccountHolder
        case saveKycCheckStatus
        case suspendAccount
        case unSuspendAccount
        case updateAccountHolderState
        case verification
        case other(String)
    }
}
