import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Open.Banking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BSBAccountIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("bsbCode")
        public var bsbCode: String

        public init(accountNumber: String, bsbCode: String) {
            self.accountNumber = accountNumber
            self.bsbCode = bsbCode
        }
    }
}
