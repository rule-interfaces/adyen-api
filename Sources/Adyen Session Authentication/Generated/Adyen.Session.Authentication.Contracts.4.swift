public import Adyen_Session_Authentication_Types

extension Adyen.Session.Authentication.Path {
    public struct Sessions: Sendable {
        package let contract: AdyenSessionAuthenticationContracts.API
    }
}

extension Adyen.Session.Authentication.Path {
    public var sessions: Adyen.Session.Authentication.Path.Sessions { .init(contract: contract) }
}

extension Adyen.Session.Authentication.Path.Sessions {
    public func create(
        policy: Adyen.Session.Authentication.Policy,
        product: AdyenSessionAuthenticationContracts.API.Sessions.Request.Create.Product,
        allowOrigin: String? = nil
    ) async throws(Adyen.Session.Authentication.Failure) -> Adyen.Session.Authentication.AuthenticationSessionResponse {
        try await self.contract.sessions.create(AdyenSessionAuthenticationContracts.API.Sessions.Request.Create(policy: policy, product: product, allowOrigin: allowOrigin))
    }
}
