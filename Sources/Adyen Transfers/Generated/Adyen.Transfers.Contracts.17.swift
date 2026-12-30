public import Adyen_Transfers_Types

extension Adyen.Transfers.Path {
    public struct Transfer: Sendable {
        package let contract: AdyenTransfersContracts.API
        package let transferId: String
    }
}

extension Adyen.Transfers.Path {
    public func transfer(_ transferId: String) -> Adyen.Transfers.Path.Transfer { .init(contract: contract, transferId: transferId) }
}

extension Adyen.Transfers.Path.Transfer {
    public func returnFunds(amount: Adyen.Transfers.Amount, reference: String? = nil, idempotencyKey: String? = nil) async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.ReturnTransferResponse {
        try await self.contract.transfers.returnFunds(
            transferId: self.transferId,
            AdyenTransfersContracts.API.Transfers.Request.ReturnFundsHeaders(idempotencyKey: idempotencyKey),
            AdyenTransfersContracts.API.Transfers.Request.ReturnFunds(amount: amount, reference: reference)
        )
    }

    public func get() async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.TransferData { try await self.contract.transfers.get(transferId: self.transferId) }
}
