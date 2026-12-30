import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CALocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("institutionNumber")
        public var institutionNumber: String
        @Named("transitNumber")
        public var transitNumber: String
        public let type: Adyen.Configuration.CALocalAccountIdentification.TypeValue
        @Named("accountType")
        public var accountType: Adyen.Configuration.CALocalAccountIdentification.AccountType?

        public init(accountNumber: String, institutionNumber: String, transitNumber: String, accountType: Adyen.Configuration.CALocalAccountIdentification.AccountType? = nil) {
            self.accountNumber = accountNumber
            self.institutionNumber = institutionNumber
            self.transitNumber = transitNumber
            self.accountType = accountType
            self.type = .caLocal
        }

        private init(
            accountNumber: String,
            institutionNumber: String,
            transitNumber: String,
            type: Adyen.Configuration.CALocalAccountIdentification.TypeValue,
            accountType: Adyen.Configuration.CALocalAccountIdentification.AccountType?
        ) {
            self.accountNumber = accountNumber
            self.institutionNumber = institutionNumber
            self.transitNumber = transitNumber
            self.type = type
            self.accountType = accountType
        }
    }
}

extension Adyen.Configuration.CALocalAccountIdentification.AccountType {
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

extension Adyen.Configuration.CALocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.CALocalAccountIdentification {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}

extension Adyen.Configuration.CALocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case caLocal
    }
}
