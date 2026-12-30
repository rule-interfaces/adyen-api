import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Authentication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelayedAuthenticationResponse: Hashable, Sendable, JSON.Coded {
        @Named("authenticationDecision")
        public var authenticationDecision: Adyen.Webhooks.Authentication.AuthenticationDecision

        public init(authenticationDecision: Adyen.Webhooks.Authentication.AuthenticationDecision) {
            self.authenticationDecision = authenticationDecision
        }
    }
}
