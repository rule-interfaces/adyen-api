public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EstimationTrackingData: Hashable, Sendable, JSON.Coded {
        @Named("estimatedArrivalTime")
        public var estimatedArrivalTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let type: Adyen.Webhooks.Transfers.EstimationTrackingData.TypeValue

        public init(estimatedArrivalTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.estimatedArrivalTime = estimatedArrivalTime
            self.type = .estimation
        }

        private init(estimatedArrivalTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, type: Adyen.Webhooks.Transfers.EstimationTrackingData.TypeValue) {
            self.estimatedArrivalTime = estimatedArrivalTime
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Transfers.EstimationTrackingData.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Transfers.EstimationTrackingData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case estimation
    }
}
