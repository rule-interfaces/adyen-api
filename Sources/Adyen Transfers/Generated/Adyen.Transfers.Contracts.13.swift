public import Adyen_Transfers_Types
public import JSON

extension Adyen.Transfers.Path.Transfers {
    public struct Cancel: Sendable {
        package let contract: AdyenTransfersContracts.API
    }
}

extension Adyen.Transfers.Path.Transfers {
    public var cancel: Adyen.Transfers.Path.Transfers.Cancel { .init(contract: contract) }
}

extension Adyen.Transfers.Path.Transfers.Cancel {
    public func callAsFunction(transferIds: [String]? = nil, idempotencyKey: String? = nil) async throws(Adyen.Transfers.Failure) -> JSON {
        try await self.contract.transfers.cancel(
            AdyenTransfersContracts.API.Transfers.Cancel.RequestValues.CallAsFunctionHeaders(idempotencyKey: idempotencyKey),
            AdyenTransfersContracts.API.Transfers.Cancel.RequestValues.CallAsFunction(transferIds: transferIds)
        )
    }
}
