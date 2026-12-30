public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UKFpsTracingData: Hashable, Sendable, JSON.Coded {
        public var fpid: String
        public let type: Adyen.Webhooks.Transfers.UKFpsTracingData.TypeValue

        public init(fpid: String) {
            self.fpid = fpid
            self.type = .ukFps
        }

        private init(fpid: String, type: Adyen.Webhooks.Transfers.UKFpsTracingData.TypeValue) {
            self.fpid = fpid
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Transfers.UKFpsTracingData.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Transfers.UKFpsTracingData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ukFps
    }
}
