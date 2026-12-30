import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BRLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("bankCode")
        public var bankCode: String
        @Named("branchNumber")
        public var branchNumber: String
        public let type: Adyen.Webhooks.Transfers.BRLocalAccountIdentification.TypeValue
        public var ispb: String?

        public init(accountNumber: String, bankCode: String, branchNumber: String, ispb: String? = nil) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.branchNumber = branchNumber
            self.ispb = ispb
            self.type = .brLocal
        }

        private init(accountNumber: String, bankCode: String, branchNumber: String, type: Adyen.Webhooks.Transfers.BRLocalAccountIdentification.TypeValue, ispb: String?) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.branchNumber = branchNumber
            self.type = type
            self.ispb = ispb
        }
    }
}

extension Adyen.Webhooks.Transfers.BRLocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Transfers.BRLocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case brLocal
    }
}
