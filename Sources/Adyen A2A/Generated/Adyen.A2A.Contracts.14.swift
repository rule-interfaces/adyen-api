public import Adyen_A2A_Types

extension Adyen.A2A.Path.Ideal.Profile {
    public struct AuthLink: Sendable {
        package let contract: AdyenA2AContracts.API
    }
}

extension Adyen.A2A.Path.Ideal.Profile {
    public var authLink: Adyen.A2A.Path.Ideal.Profile.AuthLink { .init(contract: contract) }
}

extension Adyen.A2A.Path.Ideal.Profile.AuthLink {
    public func create(accountHolderId: String) async throws(Adyen.A2A.Failure) -> Adyen.A2A.IdealAuthLinkResponse {
        try await self.contract.ideal.profile.authLink.create(AdyenA2AContracts.API.Ideal.Profile.AuthLink.Request.Create(accountHolderId: accountHolderId))
    }
}
