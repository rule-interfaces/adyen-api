import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SELocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("clearingNumber")
        public var clearingNumber: String
        public let type: Adyen.Webhooks.Transfers.SELocalAccountIdentification.TypeValue

        public init(accountNumber: String, clearingNumber: String) {
            self.accountNumber = accountNumber
            self.clearingNumber = clearingNumber
            self.type = .seLocal
        }

        private init(accountNumber: String, clearingNumber: String, type: Adyen.Webhooks.Transfers.SELocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.clearingNumber = clearingNumber
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Transfers.SELocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Transfers.SELocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case seLocal
    }
}
