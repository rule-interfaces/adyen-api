public import Adyen_Transfers_Types

extension Adyen.Transfers.Path {
    public struct Grants: Sendable {
        package let contract: AdyenTransfersContracts.API
    }
}

extension Adyen.Transfers.Path {
    public var grants: Adyen.Transfers.Path.Grants { .init(contract: contract) }
}

extension Adyen.Transfers.Path.Grants {
    @available(*, deprecated, message: "Use the `/grants` endpoint from the [Capital API](https://docs.adyen.com/api-explorer/capital/latest/get/grants) instead.")
    public func list(counterpartyAccountHolderId: String? = nil) async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.CapitalGrants {
        try await self.contract.grants.list(AdyenTransfersContracts.API.Grants.Request.ListQuery(counterpartyAccountHolderId: counterpartyAccountHolderId))
    }

    @available(*, deprecated, message: "Use the `/grants` endpoint from the [Capital API](https://docs.adyen.com/api-explorer/capital/latest/post/grants) instead.")
    public func create(
        grantAccountId: String,
        grantOfferId: String,
        counterparty: Adyen.Transfers.GrantInfoCounterparty? = nil,
        idempotencyKey: String? = nil
    ) async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.CapitalGrant {
        try await self.contract.grants.create(
            AdyenTransfersContracts.API.Grants.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            AdyenTransfersContracts.API.Grants.Request.Create(grantAccountId: grantAccountId, grantOfferId: grantOfferId, counterparty: counterparty)
        )
    }
}
