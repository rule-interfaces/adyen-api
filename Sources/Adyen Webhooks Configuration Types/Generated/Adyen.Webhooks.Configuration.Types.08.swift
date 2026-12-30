public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutScheduleStateNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Configuration.PayoutStateWebhookData
        public var environment: String
        public var type: Adyen.Webhooks.Configuration.PayoutScheduleStateNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            data: Adyen.Webhooks.Configuration.PayoutStateWebhookData,
            environment: String,
            type: Adyen.Webhooks.Configuration.PayoutScheduleStateNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Configuration.PayoutScheduleStateNotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.balanceAccountPayoutScheduleExecution.succeeded": .balancePlatformBalanceAccountPayoutScheduleExecutionSucceeded
            case "balancePlatform.balanceAccountPayoutScheduleExecution.failed": .balancePlatformBalanceAccountPayoutScheduleExecutionFailed
            case "balancePlatform.balanceAccountPayoutScheduleExecution.skipped": .balancePlatformBalanceAccountPayoutScheduleExecutionSkipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformBalanceAccountPayoutScheduleExecutionSucceeded: "balancePlatform.balanceAccountPayoutScheduleExecution.succeeded"
        case .balancePlatformBalanceAccountPayoutScheduleExecutionFailed: "balancePlatform.balanceAccountPayoutScheduleExecution.failed"
        case .balancePlatformBalanceAccountPayoutScheduleExecutionSkipped: "balancePlatform.balanceAccountPayoutScheduleExecution.skipped"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.PayoutScheduleStateNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformBalanceAccountPayoutScheduleExecutionSucceeded
        case balancePlatformBalanceAccountPayoutScheduleExecutionFailed
        case balancePlatformBalanceAccountPayoutScheduleExecutionSkipped
        case other(String)
    }
}
