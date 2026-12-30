import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BRLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("bankCode")
        public var bankCode: String
        @Named("branchNumber")
        public var branchNumber: String
        public let type: Adyen.Webhooks.Accounting.BRLocalAccountIdentification.TypeValue

        public init(accountNumber: String, bankCode: String, branchNumber: String) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.branchNumber = branchNumber
            self.type = .brLocal
        }

        private init(accountNumber: String, bankCode: String, branchNumber: String, type: Adyen.Webhooks.Accounting.BRLocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.branchNumber = branchNumber
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Accounting.BRLocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Accounting.BRLocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case brLocal
    }
}
