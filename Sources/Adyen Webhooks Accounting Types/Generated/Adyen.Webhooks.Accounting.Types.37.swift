public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalBankIdentification: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var type: Adyen.Webhooks.Accounting.AdditionalBankIdentification.TypeValue?

        public init(code: String? = nil, type: Adyen.Webhooks.Accounting.AdditionalBankIdentification.TypeValue? = nil) {
            self.code = code
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Accounting.AdditionalBankIdentification.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gbSortCode": .gbSortCode
            case "usRoutingNumber": .usRoutingNumber
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gbSortCode: "gbSortCode"
        case .usRoutingNumber: "usRoutingNumber"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Accounting.AdditionalBankIdentification {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gbSortCode
        case usRoutingNumber
        case other(String)
    }
}
