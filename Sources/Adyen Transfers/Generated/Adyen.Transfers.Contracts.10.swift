public import Adyen_Transfers_Types
public import Coder
public import IETF_RFC_3339

extension Adyen.Transfers.Path {
    public struct Transactions: Sendable {
        package let contract: AdyenTransfersContracts.API
    }
}

extension Adyen.Transfers.Path {
    public var transactions: Adyen.Transfers.Path.Transactions { .init(contract: contract) }
}

extension Adyen.Transfers.Path.Transactions {
    public func list(
        createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        balancePlatform: String? = nil,
        paymentInstrumentId: String? = nil,
        accountHolderId: String? = nil,
        balanceAccountId: String? = nil,
        cursor: String? = nil,
        sortOrder: AdyenTransfersContracts.API.Transactions.Request.ListQuery.SortOrder? = nil,
        limit: Int32? = nil
    ) async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.TransactionSearchResponse {
        try await self.contract.transactions.list(
            AdyenTransfersContracts.API.Transactions.Request.ListQuery(
                createdSince: createdSince,
                createdUntil: createdUntil,
                balancePlatform: balancePlatform,
                paymentInstrumentId: paymentInstrumentId,
                accountHolderId: accountHolderId,
                balanceAccountId: balanceAccountId,
                cursor: cursor,
                sortOrder: sortOrder,
                limit: limit
            )
        )
    }
}
