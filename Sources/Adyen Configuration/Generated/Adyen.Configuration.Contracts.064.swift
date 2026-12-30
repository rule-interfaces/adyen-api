public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct PublicKey: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var publicKey: Adyen.Configuration.Path.PublicKey { .init(contract: contract) }
}

extension Adyen.Configuration.Path.PublicKey {
    public func get(purpose: String? = nil, format: String? = nil) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.PublicKeyResponse {
        try await self.contract.publicKey.get(AdyenConfigurationContracts.API.PublicKey.Request.GetQuery(purpose: purpose, format: format))
    }
}
