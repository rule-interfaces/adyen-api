public import Adyen_Transfers_Types

extension Adyen.Transfers.Path {
    public struct Grant: Sendable {
        package let contract: AdyenTransfersContracts.API
        package let id: String
    }
}

extension Adyen.Transfers.Path {
    public func grant(_ id: String) -> Adyen.Transfers.Path.Grant { .init(contract: contract, id: id) }
}

extension Adyen.Transfers.Path.Grant {
    @available(*, deprecated, message: "Use the `/grants/{grantId}` endpoint from the [Capital API](https://docs.adyen.com/api-explorer/capital/latest/get/grants/(grantId)) instead.")
    public func get() async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.CapitalGrant { try await self.contract.grants.get(id: self.id) }
}
