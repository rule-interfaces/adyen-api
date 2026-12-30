public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessingTypesRestriction: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var value: [Adyen.Configuration.ProcessingTypesRestriction.Value]?

        public init(operation: String, value: [Adyen.Configuration.ProcessingTypesRestriction.Value]? = nil) {
            self.operation = operation
            self.value = value
        }
    }
}

extension Adyen.Configuration.ProcessingTypesRestriction.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "atmWithdraw": .atmWithdraw
            case "balanceInquiry": .balanceInquiry
            case "ecommerce": .ecommerce
            case "moto": .moto
            case "pos": .pos
            case "recurring": .recurring
            case "token": .token
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .atmWithdraw: "atmWithdraw"
        case .balanceInquiry: "balanceInquiry"
        case .ecommerce: "ecommerce"
        case .moto: "moto"
        case .pos: "pos"
        case .recurring: "recurring"
        case .token: "token"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Adyen.Configuration.ProcessingTypesRestriction {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case atmWithdraw
        case balanceInquiry
        case ecommerce
        case moto
        case pos
        case recurring
        case token
        case unknown
        case other(String)
    }
}
