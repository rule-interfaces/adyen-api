import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HKLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("clearingCode")
        public var clearingCode: String
        public let type: Adyen.Configuration.HKLocalAccountIdentification.TypeValue

        public init(accountNumber: String, clearingCode: String) {
            self.accountNumber = accountNumber
            self.clearingCode = clearingCode
            self.type = .hkLocal
        }

        private init(accountNumber: String, clearingCode: String, type: Adyen.Configuration.HKLocalAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.clearingCode = clearingCode
            self.type = type
        }
    }
}

extension Adyen.Configuration.HKLocalAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Configuration.HKLocalAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hkLocal
    }
}
