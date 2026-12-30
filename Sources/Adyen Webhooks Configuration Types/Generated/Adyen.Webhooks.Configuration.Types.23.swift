public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutStateWebhookData: Hashable, Sendable, JSON.Coded {
        @Named("balanceAccountId")
        public var balanceAccountId: String?
        @Named("balanceAccountPayoutScheduleId")
        public var balanceAccountPayoutScheduleId: String?
        @Named("balancePlatform")
        public var balancePlatform: String?
        public var result: Adyen.Webhooks.Configuration.PayoutStateWebhookData.Result?
        @Named("resultDetails")
        public var resultDetails: Adyen.Webhooks.Configuration.ResultDetails?
        @Named("triggeredAt")
        public var triggeredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            balanceAccountId: String? = nil,
            balanceAccountPayoutScheduleId: String? = nil,
            balancePlatform: String? = nil,
            result: Adyen.Webhooks.Configuration.PayoutStateWebhookData.Result? = nil,
            resultDetails: Adyen.Webhooks.Configuration.ResultDetails? = nil,
            triggeredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.balanceAccountId = balanceAccountId
            self.balanceAccountPayoutScheduleId = balanceAccountPayoutScheduleId
            self.balancePlatform = balancePlatform
            self.result = result
            self.resultDetails = resultDetails
            self.triggeredAt = triggeredAt
        }
    }
}

extension Adyen.Webhooks.Configuration.PayoutStateWebhookData.Result {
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

extension Adyen.Webhooks.Configuration.PayoutStateWebhookData {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case skipped
        case succeeded
        case other(String)
    }
}
