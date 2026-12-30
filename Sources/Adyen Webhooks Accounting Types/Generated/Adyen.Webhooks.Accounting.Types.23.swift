import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DKLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("bankCode")
        public var bankCode: String
        public let type: Adyen.Webhooks.Accounting.DKLocalAccountIdentification.TypeValue

        public init(accountNumber: String, bankCode: String) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.type = .dkLocal
        }

        private init(accountNumber: String, bankCode: String, type: Adyen.Webhooks.Accounting.DKLocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Accounting.DKLocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Accounting.DKLocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dkLocal
    }
}
