import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DetailsRequestAuthenticationData: Hashable, Sendable, JSON.Coded {
        @Named("authenticationOnly")
        public var authenticationOnly: Bool?

        public init(authenticationOnly: Bool? = nil) {
            self.authenticationOnly = authenticationOnly
        }
    }
}
