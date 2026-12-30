import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SELocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("accountNumber")
        public var accountNumber: String
        @Named("clearingNumber")
        public var clearingNumber: String

        public init(type: String, accountNumber: String, clearingNumber: String) {
            self.type = type
            self.accountNumber = accountNumber
            self.clearingNumber = clearingNumber
        }
    }
}
