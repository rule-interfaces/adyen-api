import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct USLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("routingNumber")
        public var routingNumber: String
        public let type: Adyen.Transfers.USLocalAccountIdentification.TypeValue
        @Named("accountType")
        public var accountType: Adyen.Transfers.USLocalAccountIdentification.AccountType?

        public init(accountNumber: String, routingNumber: String, accountType: Adyen.Transfers.USLocalAccountIdentification.AccountType? = nil) {
            self.accountNumber = accountNumber
            self.routingNumber = routingNumber
            self.accountType = accountType
            self.type = .usLocal
        }

        private init(
            accountNumber: String,
            routingNumber: String,
            type: Adyen.Transfers.USLocalAccountIdentification.TypeValue,
            accountType: Adyen.Transfers.USLocalAccountIdentification.AccountType?
        ) {
            self.accountNumber = accountNumber
            self.routingNumber = routingNumber
            self.type = type
            self.accountType = accountType
        }
    }
}

extension Adyen.Transfers.USLocalAccountIdentification.AccountType {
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

extension Adyen.Transfers.USLocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Transfers.USLocalAccountIdentification {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case checking
        case savings
        case other(String)
    }
}

extension Adyen.Transfers.USLocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usLocal
    }
}
