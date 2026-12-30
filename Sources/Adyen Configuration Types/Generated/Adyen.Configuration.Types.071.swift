import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HULocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        public let type: Adyen.Configuration.HULocalAccountIdentification.TypeValue

        public init(accountNumber: String) {
            self.accountNumber = accountNumber
            self.type = .huLocal
        }

        private init(accountNumber: String, type: Adyen.Configuration.HULocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.type = type
        }
    }
}

extension Adyen.Configuration.HULocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.HULocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case huLocal
    }
}
