import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Open.Banking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BACSAccountIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("sortCode")
        public var sortCode: String

        public init(accountNumber: String, sortCode: String) {
            self.accountNumber = accountNumber
            self.sortCode = sortCode
        }
    }
}
