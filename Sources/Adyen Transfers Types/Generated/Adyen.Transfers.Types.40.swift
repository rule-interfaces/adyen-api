public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkReason: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var description: String?
        public var namespace: Adyen.Transfers.NetworkReason.Namespace?

        public init(code: String? = nil, description: String? = nil, namespace: Adyen.Transfers.NetworkReason.Namespace? = nil) {
            self.code = code
            self.description = description
            self.namespace = namespace
        }
    }
}

extension Adyen.Transfers.NetworkReason.Namespace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "iso8583ResponseCode": .iso8583ResponseCode
            case "ukFpsRejectionCode": .ukFpsRejectionCode
            case "ukFpsReturnReasonCode": .ukFpsReturnReasonCode
            case "usAchCorrectionReasonCode": .usAchCorrectionReasonCode
            case "usAchReturnReasonCode": .usAchReturnReasonCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .iso8583ResponseCode: "iso8583ResponseCode"
        case .ukFpsRejectionCode: "ukFpsRejectionCode"
        case .ukFpsReturnReasonCode: "ukFpsReturnReasonCode"
        case .usAchCorrectionReasonCode: "usAchCorrectionReasonCode"
        case .usAchReturnReasonCode: "usAchReturnReasonCode"
        case .other(let value): value
        }
    }
}

extension Adyen.Transfers.NetworkReason {
    public enum Namespace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case iso8583ResponseCode
        case ukFpsRejectionCode
        case ukFpsReturnReasonCode
        case usAchCorrectionReasonCode
        case usAchReturnReasonCode
        case other(String)
    }
}
