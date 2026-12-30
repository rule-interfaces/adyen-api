public import Adyen_Capital_Types

extension Adyen.Capital.Path {
    public struct Grants: Sendable {
        package let contract: AdyenCapitalContracts.API
    }
}

extension Adyen.Capital.Path {
    public var grants: Adyen.Capital.Path.Grants { .init(contract: contract) }
}

extension Adyen.Capital.Path.Grants {
    public func list(counterpartyAccountHolderId: String) async throws(Adyen.Capital.Failure) -> Adyen.Capital.Grants {
        try await self.contract.grants.list(AdyenCapitalContracts.API.Grants.Request.ListQuery(counterpartyAccountHolderId: counterpartyAccountHolderId))
    }

    public func create(grantAccountId: String, grantOfferId: String, counterparty: Adyen.Capital.GrantInfoCounterparty? = nil) async throws(Adyen.Capital.Failure) -> Adyen.Capital.Grant {
        try await self.contract.grants.create(AdyenCapitalContracts.API.Grants.Request.Create(grantAccountId: grantAccountId, grantOfferId: grantOfferId, counterparty: counterparty))
    }
}
