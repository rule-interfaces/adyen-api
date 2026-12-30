public import Adyen_Transfers_Types
public import JSON

extension Adyen.Transfers.Path.Transfers {
    public struct Approve: Sendable {
        package let contract: AdyenTransfersContracts.API
    }
}

extension Adyen.Transfers.Path.Transfers {
    public var approve: Adyen.Transfers.Path.Transfers.Approve { .init(contract: contract) }
}

extension Adyen.Transfers.Path.Transfers.Approve {
    public func callAsFunction(transferIds: [String]? = nil, idempotencyKey: String? = nil, wwwAuthenticate: String? = nil) async throws(Adyen.Transfers.Failure) -> JSON {
        try await self.contract.transfers.approve(
            AdyenTransfersContracts.API.Transfers.Approve.RequestValues.CallAsFunctionHeaders(idempotencyKey: idempotencyKey, wwwAuthenticate: wwwAuthenticate),
            AdyenTransfersContracts.API.Transfers.Approve.RequestValues.CallAsFunction(transferIds: transferIds)
        )
    }
}
