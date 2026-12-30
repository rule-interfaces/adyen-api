import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UKLocalMandateAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("sortCode")
        public var sortCode: String
        public let type: Adyen.Webhooks.Configuration.UKLocalMandateAccountIdentification.TypeValue

        public init(accountNumber: String, sortCode: String) {
            self.accountNumber = accountNumber
            self.sortCode = sortCode
            self.type = .ukLocal
        }

        private init(accountNumber: String, sortCode: String, type: Adyen.Webhooks.Configuration.UKLocalMandateAccountIdentification.TypeValue) {
            self.accountNumber = accountNumber
            self.sortCode = sortCode
            self.type = type
        }
    }
}

extension Adyen.Webhooks.Configuration.UKLocalMandateAccountIdentification.TypeValue {
    public var description: String { rawValue }
}

extension Adyen.Webhooks.Configuration.UKLocalMandateAccountIdentification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ukLocal
    }
}
