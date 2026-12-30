import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NZLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        public let type: Adyen.Legal.Entity.NZLocalAccountIdentification.TypeValue

        public init(accountNumber: String) {
            self.accountNumber = accountNumber
            self.type = .nzLocal
        }

        private init(accountNumber: String, type: Adyen.Legal.Entity.NZLocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.type = type
        }
    }
}

extension Adyen.Legal.Entity.NZLocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Legal.Entity.NZLocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nzLocal
    }
}
