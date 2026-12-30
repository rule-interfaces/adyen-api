import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DKLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("bankCode")
        public var bankCode: String
        public let type: Adyen.Legal.Entity.DKLocalAccountIdentification.TypeValue

        public init(accountNumber: String, bankCode: String) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.type = .dkLocal
        }

        private init(accountNumber: String, bankCode: String, type: Adyen.Legal.Entity.DKLocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.bankCode = bankCode
            self.type = type
        }
    }
}

extension Adyen.Legal.Entity.DKLocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Legal.Entity.DKLocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dkLocal
    }
}
