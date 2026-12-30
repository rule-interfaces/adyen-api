import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DKLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("accountNumber")
        public var accountNumber: String
        @Named("bankCode")
        public var bankCode: String

        public init(type: String, accountNumber: String, bankCode: String) {
            self.type = type
            self.accountNumber = accountNumber
            self.bankCode = bankCode
        }
    }
}
