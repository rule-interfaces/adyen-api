import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SGLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        public var bic: String
        @Absent(Adyen.Transfers.SGLocalAccountIdentification.TypeValue.sgLocal)
        public let type: Adyen.Transfers.SGLocalAccountIdentification.TypeValue

        public init(accountNumber: String, bic: String) {
            self.accountNumber = accountNumber
            self.bic = bic
            self.type = .sgLocal
        }

        private init(accountNumber: String, bic: String, type: Adyen.Transfers.SGLocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.bic = bic
            self.type = type
        }
    }
}

extension Adyen.Transfers.SGLocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Transfers.SGLocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sgLocal
    }
}
