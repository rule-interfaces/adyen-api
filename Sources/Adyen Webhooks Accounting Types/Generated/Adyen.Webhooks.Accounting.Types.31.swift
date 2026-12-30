import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UKLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("sortCode")
        public var sortCode: String
        public let type: Adyen.Webhooks.Accounting.UKLocalAccountIdentification.TypeValue

        public init(accountNumber: String, sortCode: String) {
            self.accountNumber = accountNumber
            self.sortCode = sortCode
            self.type = .ukLocal
        }

        private init(accountNumber: String, sortCode: String, type: Adyen.Webhooks.Accounting.UKLocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.sortCode = sortCode
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Accounting.UKLocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Accounting.UKLocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ukLocal
    }
}
