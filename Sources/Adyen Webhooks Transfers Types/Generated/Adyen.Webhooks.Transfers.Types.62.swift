public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalBankIdentification: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var type: Adyen.Webhooks.Transfers.AdditionalBankIdentification.TypeValue?

        public init(code: String? = nil, type: Adyen.Webhooks.Transfers.AdditionalBankIdentification.TypeValue? = nil) {
            self.code = code
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Transfers.AdditionalBankIdentification.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auBsbCode": .auBsbCode
            case "caRoutingNumber": .caRoutingNumber
            case "gbSortCode": .gbSortCode
            case "usRoutingNumber": .usRoutingNumber
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auBsbCode: "auBsbCode"
        case .caRoutingNumber: "caRoutingNumber"
        case .gbSortCode: "gbSortCode"
        case .usRoutingNumber: "usRoutingNumber"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Transfers.AdditionalBankIdentification {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auBsbCode
        case caRoutingNumber
        case gbSortCode
        case usRoutingNumber
        case other(String)
    }
}
