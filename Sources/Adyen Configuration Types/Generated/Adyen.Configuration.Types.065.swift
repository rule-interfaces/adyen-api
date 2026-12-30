import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AULocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("bsbCode")
        public var bsbCode: String
        public let type: Adyen.Configuration.AULocalAccountIdentification.TypeValue

        public init(accountNumber: String, bsbCode: String) {
            self.accountNumber = accountNumber
            self.bsbCode = bsbCode
            self.type = .auLocal
        }

        private init(accountNumber: String, bsbCode: String, type: Adyen.Configuration.AULocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.bsbCode = bsbCode
            self.type = type
        }
    }
}

extension Adyen.Configuration.AULocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.AULocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auLocal
    }
}
