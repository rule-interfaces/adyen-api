public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SweepExecutionNotificationData: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        @Named("balanceAccountSweepId")
        public var balanceAccountSweepId: String?
        @Named("balancePlatform")
        public var balancePlatform: String?
        public var id: String?
        public var result: Adyen.Webhooks.Configuration.SweepExecutionNotificationData.Result?
        @Named("resultDetails")
        public var resultDetails: Adyen.Webhooks.Configuration.SweepResultDetails?
        @Named("triggeredAt")
        public var triggeredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            balanceAccountId: String? = nil,
            balanceAccountSweepId: String? = nil,
            balancePlatform: String? = nil,
            id: String? = nil,
            result: Adyen.Webhooks.Configuration.SweepExecutionNotificationData.Result? = nil,
            resultDetails: Adyen.Webhooks.Configuration.SweepResultDetails? = nil,
            triggeredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.balanceAccountId = balanceAccountId
            self.balanceAccountSweepId = balanceAccountSweepId
            self.balancePlatform = balancePlatform
            self.id = id
            self.result = result
            self.resultDetails = resultDetails
            self.triggeredAt = triggeredAt
        }
    }
}

extension Adyen.Webhooks.Configuration.SweepExecutionNotificationData.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "skipped": .skipped
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .skipped: "skipped"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Configuration.SweepExecutionNotificationData {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}
