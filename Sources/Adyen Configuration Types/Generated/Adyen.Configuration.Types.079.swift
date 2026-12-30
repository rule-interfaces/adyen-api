import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UKLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("sortCode")
        public var sortCode: String
        public let type: Adyen.Configuration.UKLocalAccountIdentification.TypeValue

        public init(accountNumber: String, sortCode: String) {
            self.accountNumber = accountNumber
            self.sortCode = sortCode
            self.type = .ukLocal
        }

        private init(accountNumber: String, sortCode: String, type: Adyen.Configuration.UKLocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.sortCode = sortCode
            self.type = type
        }
    }
}

extension Adyen.Configuration.UKLocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.UKLocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ukLocal
    }
}
