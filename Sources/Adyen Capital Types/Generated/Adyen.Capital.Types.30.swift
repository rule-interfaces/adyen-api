import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CALocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("accountNumber")
        public var accountNumber: String
        @Named("institutionNumber")
        public var institutionNumber: String
        @Named("transitNumber")
        public var transitNumber: String
        @Named("accountType")
        public var accountType: Adyen.Capital.CALocalAccountIdentification.AccountType?

        public init(type: String, accountNumber: String, institutionNumber: String, transitNumber: String, accountType: Adyen.Capital.CALocalAccountIdentification.AccountType? = nil) {
            self.type = type
            self.accountNumber = accountNumber
            self.institutionNumber = institutionNumber
            self.transitNumber = transitNumber
            self.accountType = accountType
        }
    }
}

extension Adyen.Capital.CALocalAccountIdentification.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "checking": .checking
            case "savings": .savings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .checking: "checking"
        case .savings: "savings"
        case .other(let value): value
        }
    }
}

extension Adyen.Capital.CALocalAccountIdentification {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}
