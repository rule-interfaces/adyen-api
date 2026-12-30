public import Adyen_A2A_Types

extension Adyen.A2A.Path.Ideal.Profile {
    public struct Register: Sendable {
        package let contract: AdyenA2AContracts.API
    }
}

extension Adyen.A2A.Path.Ideal.Profile {
    public var register: Adyen.A2A.Path.Ideal.Profile.Register { .init(contract: contract) }
}

extension Adyen.A2A.Path.Ideal.Profile.Register {
    public func callAsFunction(accountHolderId: String, paymentInstrumentIds: [String]) async throws(Adyen.A2A.Failure) -> Adyen.A2A.ProfileRegistrationResponse {
        try await self.contract.ideal.profile.register(
            AdyenA2AContracts.API.Ideal.Profile.Register.RequestValues.CallAsFunction(accountHolderId: accountHolderId, paymentInstrumentIds: paymentInstrumentIds)
        )
    }
}
