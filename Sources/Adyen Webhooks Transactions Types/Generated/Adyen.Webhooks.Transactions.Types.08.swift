import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transactions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BankCategoryData: Hashable, Sendable, JSON.Coded {
        @Absent(Adyen.Webhooks.Transactions.BankCategoryData.TypeValue.bank)
        public let type: Adyen.Webhooks.Transactions.BankCategoryData.TypeValue
        public var priority: Adyen.Webhooks.Transactions.BankCategoryData.Priority?

        public init(priority: Adyen.Webhooks.Transactions.BankCategoryData.Priority? = nil) {
            self.priority = priority
            self.type = .bank
        }

        private init(type: Adyen.Webhooks.Transactions.BankCategoryData.TypeValue, priority: Adyen.Webhooks.Transactions.BankCategoryData.Priority?) {
            self.type = type
            self.priority = priority
        }
    }
}

extension Adyen.Webhooks.Transactions.BankCategoryData.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "crossBorder": .crossBorder
            case "fast": .fast
            case "instant": .instant
            case "internal": .`internal`
            case "regular": .regular
            case "wire": .wire
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crossBorder: "crossBorder"
        case .fast: "fast"
        case .instant: "instant"
        case .`internal`: "internal"
        case .regular: "regular"
        case .wire: "wire"
        case .other(let value): value
        }
    }
}

extension Adyen.Webhooks.Transactions.BankCategoryData.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Transactions.BankCategoryData {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case crossBorder
        case fast
        case instant
        case `internal`
        case regular
        case wire
        case other(String)
    }
}

extension Adyen.Webhooks.Transactions.BankCategoryData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bank
    }
}
