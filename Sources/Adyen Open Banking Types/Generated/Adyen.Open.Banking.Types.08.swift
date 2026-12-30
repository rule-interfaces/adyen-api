import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Open.Banking {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ACHAccountIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("accountNumber")
        public var accountNumber: String
        @Named("routingNumber")
        public var routingNumber: String
        @Named("accountLastDigits")
        public var accountLastDigits: String?
        @Named("isTokenized")
        public var isTokenized: Bool?

        public init(accountNumber: String, routingNumber: String, accountLastDigits: String? = nil, isTokenized: Bool? = nil) {
            self.accountNumber = accountNumber
            self.routingNumber = routingNumber
            self.accountLastDigits = accountLastDigits
            self.isTokenized = isTokenized
        }
    }
}
