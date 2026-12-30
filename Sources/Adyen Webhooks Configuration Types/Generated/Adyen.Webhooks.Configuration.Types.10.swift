public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SweepExecutionNotificationRequest: Hashable, Sendable, JSON.Coded {
        public var data: Adyen.Webhooks.Configuration.SweepExecutionNotificationData
        public var environment: String
        public var type: Adyen.Webhooks.Configuration.SweepExecutionNotificationRequest.TypeValue
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            data: Adyen.Webhooks.Configuration.SweepExecutionNotificationData,
            environment: String,
            type: Adyen.Webhooks.Configuration.SweepExecutionNotificationRequest.TypeValue,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.data = data
            self.environment = environment
            self.type = type
            self.timestamp = timestamp
        }
    }
}

extension Adyen.Webhooks.Configuration.SweepExecutionNotificationRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "balancePlatform.balanceAccountSweepExecution.succeeded": .balancePlatformBalanceAccountSweepExecutionSucceeded
            case "balancePlatform.balanceAccountSweepExecution.skipped": .balancePlatformBalanceAccountSweepExecutionSkipped
            case "balancePlatform.balanceAccountSweepExecution.failed": .balancePlatformBalanceAccountSweepExecutionFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .balancePlatformBalanceAccountSweepExecutionSucceeded: "balancePlatform.balanceAccountSweepExecution.succeeded"
        case .balancePlatformBalanceAccountSweepExecutionSkipped: "balancePlatform.balanceAccountSweepExecution.skipped"
        case .balancePlatformBalanceAccountSweepExecutionFailed: "balancePlatform.balanceAccountSweepExecution.failed"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.SweepExecutionNotificationRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case balancePlatformBalanceAccountSweepExecutionSucceeded
        case balancePlatformBalanceAccountSweepExecutionSkipped
        case balancePlatformBalanceAccountSweepExecutionFailed
        case other(String)
    }
}
