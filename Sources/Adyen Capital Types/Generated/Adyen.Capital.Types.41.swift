import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SGLocalAccountIdentification: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        public var bic: String
        public var type: String?

        public init(accountNumber: String, bic: String, type: String? = nil) {
            self.accountNumber = accountNumber
            self.bic = bic
            self.type = type
        }
    }
}
