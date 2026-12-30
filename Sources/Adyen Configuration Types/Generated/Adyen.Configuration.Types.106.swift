public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayoutSweepExecution: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var result: Adyen.Configuration.PayoutSweepExecution.Result?
        @Named("resultDetails")
        public var resultDetails: Adyen.Configuration.PayoutSweepExecutionDetails?
        @Named("triggeredAt")
        public var triggeredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            result: Adyen.Configuration.PayoutSweepExecution.Result? = nil,
            resultDetails: Adyen.Configuration.PayoutSweepExecutionDetails? = nil,
            triggeredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.result = result
            self.resultDetails = resultDetails
            self.triggeredAt = triggeredAt
        }
    }
}

extension Adyen.Configuration.PayoutSweepExecution.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.PayoutSweepExecution {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case succeeded
        case other(String)
    }
}
