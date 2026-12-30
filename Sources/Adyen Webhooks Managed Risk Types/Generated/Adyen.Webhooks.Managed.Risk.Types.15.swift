public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Managed.Risk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SettlementDelayLiftedNotificationResource: Hashable, Sendable, JSON.Coded {
        @Named("accountHolderId")
        public var accountHolderId: String
        public var reason: Adyen.Webhooks.Managed.Risk.SettlementDelayLiftedNotificationResource.Reason
        @Named("balancePlatform")
        public var balancePlatform: String?
        @Named("creationDate")
        public var creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?

        public init(
            accountHolderId: String,
            reason: Adyen.Webhooks.Managed.Risk.SettlementDelayLiftedNotificationResource.Reason,
            balancePlatform: String? = nil,
            creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil
        ) {
            self.accountHolderId = accountHolderId
            self.reason = reason
            self.balancePlatform = balancePlatform
            self.creationDate = creationDate
            self.id = id
        }
    }
}

extension Adyen.Webhooks.Managed.Risk.SettlementDelayLiftedNotificationResource.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "paymentProcessingEnabled": .paymentProcessingEnabled
            case "settlementDelayChanged": .settlementDelayChanged
            case "riskReviewPeriodPassed": .riskReviewPeriodPassed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paymentProcessingEnabled: "paymentProcessingEnabled"
        case .settlementDelayChanged: "settlementDelayChanged"
        case .riskReviewPeriodPassed: "riskReviewPeriodPassed"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Managed.Risk.SettlementDelayLiftedNotificationResource {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paymentProcessingEnabled
        case settlementDelayChanged
        case riskReviewPeriodPassed
        case other(String)
    }
}
