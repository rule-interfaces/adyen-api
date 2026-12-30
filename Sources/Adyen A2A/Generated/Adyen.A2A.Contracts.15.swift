public import Adyen_A2A_Types

extension Adyen.A2A.Path.Ideal.Profile {
    public struct Authenticate: Sendable {
        package let contract: AdyenA2AContracts.API
    }
}

extension Adyen.A2A.Path.Ideal.Profile {
    public var authenticate: Adyen.A2A.Path.Ideal.Profile.Authenticate { .init(contract: contract) }
}

extension Adyen.A2A.Path.Ideal.Profile.Authenticate {
    public func callAsFunction(accountHolderId: String, payload: String) async throws(Adyen.A2A.Failure) -> Adyen.A2A.IdealAuthenticateResponse {
        try await self.contract.ideal.profile.authenticate(AdyenA2AContracts.API.Ideal.Profile.Authenticate.RequestValues.CallAsFunction(accountHolderId: accountHolderId, payload: payload))
    }
}
