public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct NetworkToken: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let networkTokenId: String
    }
}

extension Adyen.Configuration.Path {
    public func networkToken(_ networkTokenId: String) -> Adyen.Configuration.Path.NetworkToken { .init(contract: contract, networkTokenId: networkTokenId) }
}

extension Adyen.Configuration.Path.NetworkToken {
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.GetNetworkTokenResponse { try await self.contract.networkTokens.get(networkTokenId: self.networkTokenId) }

    public func update(status: AdyenConfigurationContracts.API.NetworkTokens.Request.Update.Status? = nil) async throws(Adyen.Configuration.Failure) {
        try await self.contract.networkTokens.update(networkTokenId: self.networkTokenId, AdyenConfigurationContracts.API.NetworkTokens.Request.Update(status: status))
    }
}
