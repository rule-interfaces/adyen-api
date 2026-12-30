public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct GrantAccount: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let id: String
    }
}

extension Adyen.Configuration.Path {
    public func grantAccount(_ id: String) -> Adyen.Configuration.Path.GrantAccount { .init(contract: contract, id: id) }
}

extension Adyen.Configuration.Path.GrantAccount {
    @available(*, deprecated, message: "Use the `/grantAccounts/{id}` endpoint from the [Capital API](https://docs.adyen.com/api-explorer/capital/latest/get/grantAccounts/(id)) instead.")
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.CapitalGrantAccount { try await self.contract.grantAccounts.get(id: self.id) }
}
