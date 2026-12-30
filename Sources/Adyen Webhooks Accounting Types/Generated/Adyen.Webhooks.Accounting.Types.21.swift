import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CALocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("institutionNumber")
        public var institutionNumber: String
        @Named("transitNumber")
        public var transitNumber: String
        public let type: Adyen.Webhooks.Accounting.CALocalAccountIdentification.TypeValue

        public init(accountNumber: String, institutionNumber: String, transitNumber: String) {
            self.accountNumber = accountNumber
            self.institutionNumber = institutionNumber
            self.transitNumber = transitNumber
            self.type = .caLocal
        }

        private init(accountNumber: String, institutionNumber: String, transitNumber: String, type: Adyen.Webhooks.Accounting.CALocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.institutionNumber = institutionNumber
            self.transitNumber = transitNumber
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Accounting.CALocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Accounting.CALocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case caLocal
    }
}
