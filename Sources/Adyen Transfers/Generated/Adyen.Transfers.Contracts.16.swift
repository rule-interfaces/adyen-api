public import Adyen_Transfers_Types

extension Adyen.Transfers.Path {
    public struct Transaction: Sendable {
        package let contract: AdyenTransfersContracts.API
        package let id: String
    }
}

extension Adyen.Transfers.Path {
    public func transaction(_ id: String) -> Adyen.Transfers.Path.Transaction { .init(contract: contract, id: id) }
}

extension Adyen.Transfers.Path.Transaction {
    public func get() async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.Transaction { try await self.contract.transactions.get(id: self.id) }
}
