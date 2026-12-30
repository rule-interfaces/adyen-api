public import Adyen_Transfers_Types

extension Adyen.Transfers.Path {
    public struct Cashouts: Sendable {
        package let contract: AdyenTransfersContracts.API
    }
}

extension Adyen.Transfers.Path {
    public var cashouts: Adyen.Transfers.Path.Cashouts { .init(contract: contract) }
}

extension Adyen.Transfers.Path.Cashouts {
    public func create(
        amount: Adyen.Transfers.Amount,
        instructingBalanceAccountId: String,
        counterparty: Adyen.Transfers.CashOutInfoCounterparty? = nil,
        description: String? = nil,
        fee: Adyen.Transfers.Fee? = nil,
        id: String? = nil,
        referenceForBeneficiary: String? = nil,
        transferInstrumentId: String? = nil
    ) async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.CashOut {
        try await self.contract.cashouts.create(
            AdyenTransfersContracts.API.Cashouts.Request.Create(
                amount: amount,
                instructingBalanceAccountId: instructingBalanceAccountId,
                counterparty: counterparty,
                description: description,
                fee: fee,
                id: id,
                referenceForBeneficiary: referenceForBeneficiary,
                transferInstrumentId: transferInstrumentId
            )
        )
    }
}
