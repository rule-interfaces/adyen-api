import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Open.Banking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RIXAccountIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("clearingNumber")
        public var clearingNumber: String

        public init(accountNumber: String, clearingNumber: String) {
            self.accountNumber = accountNumber
            self.clearingNumber = clearingNumber
        }
    }
}
