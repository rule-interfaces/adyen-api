import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HKLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("accountNumber")
        public var accountNumber: String
        @Named("clearingCode")
        public var clearingCode: String

        public init(type: String, accountNumber: String, clearingCode: String) {
            self.type = type
            self.accountNumber = accountNumber
            self.clearingCode = clearingCode
        }
    }
}
