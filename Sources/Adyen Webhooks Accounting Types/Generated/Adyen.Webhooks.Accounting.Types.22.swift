import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CZLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("bankCode")
        public var bankCode: String
        public let type: Adyen.Webhooks.Accounting.CZLocalAccountIdentification.TypeValue

        public init(accountNumber: String, bankCode: String) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.type = .czLocal
        }

        private init(accountNumber: String, bankCode: String, type: Adyen.Webhooks.Accounting.CZLocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Accounting.CZLocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Accounting.CZLocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case czLocal
    }
}
