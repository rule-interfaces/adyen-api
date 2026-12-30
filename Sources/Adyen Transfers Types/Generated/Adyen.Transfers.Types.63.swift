import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PLLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        public let type: Adyen.Transfers.PLLocalAccountIdentification.TypeValue

        public init(accountNumber: String) {
            self.accountNumber = accountNumber
            self.type = .plLocal
        }

        private init(accountNumber: String, type: Adyen.Transfers.PLLocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.type = type
        }
    }
}

extension Adyen.Transfers.PLLocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Transfers.PLLocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case plLocal
    }
}
