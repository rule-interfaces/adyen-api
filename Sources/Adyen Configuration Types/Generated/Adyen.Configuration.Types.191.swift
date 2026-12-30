import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UKLocalMandateAccountIdentification: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("accountNumber")
        public var accountNumber: String
        @Named("sortCode")
        public var sortCode: String

        public init(type: String, accountNumber: String, sortCode: String) {
            self.type = type
            self.accountNumber = accountNumber
            self.sortCode = sortCode
        }
    }
}
