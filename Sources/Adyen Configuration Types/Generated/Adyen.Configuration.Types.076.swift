import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PLLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        public let type: Adyen.Configuration.PLLocalAccountIdentification.TypeValue

        public init(accountNumber: String) {
            self.accountNumber = accountNumber
            self.type = .plLocal
        }

        private init(accountNumber: String, type: Adyen.Configuration.PLLocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.type = type
        }
    }
}

extension Adyen.Configuration.PLLocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.PLLocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case plLocal
    }
}
