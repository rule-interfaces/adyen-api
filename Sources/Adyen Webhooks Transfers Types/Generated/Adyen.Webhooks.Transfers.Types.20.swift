import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct USAchTracingData: Hashable, Sendable, JSON.Coded {
        @Named("traceNumber")
        public var traceNumber: String
        public let type: Adyen.Webhooks.Transfers.USAchTracingData.TypeValue

        public init(traceNumber: String) {
            self.traceNumber = traceNumber
            self.type = .usAch
        }

        private init(traceNumber: String, type: Adyen.Webhooks.Transfers.USAchTracingData.TypeValue) {
            self.traceNumber = traceNumber
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Transfers.USAchTracingData.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Transfers.USAchTracingData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usAch
    }
}
