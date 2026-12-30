import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AULocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("bsbCode")
        public var bsbCode: String
        public let type: Adyen.Transfers.AULocalAccountIdentification.TypeValue

        public init(accountNumber: String, bsbCode: String) {
            self.accountNumber = accountNumber
            self.bsbCode = bsbCode
            self.type = .auLocal
        }

        private init(accountNumber: String, bsbCode: String, type: Adyen.Transfers.AULocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.bsbCode = bsbCode
            self.type = type
        }
    }
}

extension Adyen.Transfers.AULocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Transfers.AULocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auLocal
    }
}
