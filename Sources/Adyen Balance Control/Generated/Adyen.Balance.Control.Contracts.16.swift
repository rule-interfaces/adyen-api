public import Adyen_Balance_Control_Types

extension Adyen.Balance.Control.Path {
    public struct BalanceTransfers: Sendable {
        package let contract: AdyenBalanceControlContracts.API
    }
}

extension Adyen.Balance.Control.Path {
    public var balanceTransfers: Adyen.Balance.Control.Path.BalanceTransfers { .init(contract: contract) }
}

extension Adyen.Balance.Control.Path.BalanceTransfers {
    public func create(
        amount: Adyen.Balance.Control.Amount,
        fromMerchant: String,
        toMerchant: String,
        type: AdyenBalanceControlContracts.API.BalanceTransfers.Request.Create.TypeValue,
        reference: String? = nil
    ) async throws(Adyen.Balance.Control.Failure) -> Adyen.Balance.Control.BalanceTransferResponse {
        try await self.contract.balanceTransfers.create(
            AdyenBalanceControlContracts.API.BalanceTransfers.Request.Create(amount: amount, fromMerchant: fromMerchant, toMerchant: toMerchant, type: type, reference: reference)
        )
    }
}
