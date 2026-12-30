public import Adyen_Transfers_Types
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339

extension Adyen.Transfers.Path {
    public struct Transfers: Sendable {
        package let contract: AdyenTransfersContracts.API
    }
}

extension Adyen.Transfers.Path {
    public var transfers: Adyen.Transfers.Path.Transfers { .init(contract: contract) }
}

extension Adyen.Transfers.Path.Transfers {
    public func list(
        createdSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        createdUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        balancePlatform: String? = nil,
        accountHolderId: String? = nil,
        balanceAccountId: String? = nil,
        paymentInstrumentId: String? = nil,
        reference: String? = nil,
        category: AdyenTransfersContracts.API.Transfers.Request.ListQuery.Category? = nil,
        sortOrder: AdyenTransfersContracts.API.Transfers.Request.ListQuery.SortOrder? = nil,
        cursor: String? = nil,
        limit: Int32? = nil
    ) async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.FindTransfersResponse {
        try await self.contract.transfers.list(
            AdyenTransfersContracts.API.Transfers.Request.ListQuery(
                createdSince: createdSince,
                createdUntil: createdUntil,
                balancePlatform: balancePlatform,
                accountHolderId: accountHolderId,
                balanceAccountId: balanceAccountId,
                paymentInstrumentId: paymentInstrumentId,
                reference: reference,
                category: category,
                sortOrder: sortOrder,
                cursor: cursor,
                limit: limit
            )
        )
    }

    public func create(
        amount: Adyen.Transfers.Amount,
        category: AdyenTransfersContracts.API.Transfers.Request.Create.Category,
        counterparty: Adyen.Transfers.CounterpartyInfoV3,
        balanceAccountId: String? = nil,
        description: String? = nil,
        executionDate: Adyen.Transfers.ExecutionDate? = nil,
        paymentInstrumentId: String? = nil,
        priorities: [AdyenTransfersContracts.API.Transfers.Request.Create.Priorities]? = nil,
        priority: AdyenTransfersContracts.API.Transfers.Request.Create.Priority? = nil,
        reference: String? = nil,
        referenceForBeneficiary: String? = nil,
        review: Adyen.Transfers.TransferRequestReview? = nil,
        type: AdyenTransfersContracts.API.Transfers.Request.Create.TypeValue? = nil,
        ultimateParty: Adyen.Transfers.UltimatePartyIdentification? = nil,
        idempotencyKey: String? = nil,
        wwwAuthenticate: String? = nil
    ) async throws(Adyen.Transfers.Failure) -> Adyen.Transfers.Transfer {
        try await self.contract.transfers.create(
            AdyenTransfersContracts.API.Transfers.Request.CreateHeaders(idempotencyKey: idempotencyKey, wwwAuthenticate: wwwAuthenticate),
            AdyenTransfersContracts.API.Transfers.Request.Create(
                amount: amount,
                category: category,
                counterparty: counterparty,
                balanceAccountId: balanceAccountId,
                description: description,
                executionDate: executionDate,
                paymentInstrumentId: paymentInstrumentId,
                priorities: priorities,
                priority: priority,
                reference: reference,
                referenceForBeneficiary: referenceForBeneficiary,
                review: review,
                type: type,
                ultimateParty: ultimateParty
            )
        ).body
    }

    public func createReply(
        amount: Adyen.Transfers.Amount,
        category: AdyenTransfersContracts.API.Transfers.Request.Create.Category,
        counterparty: Adyen.Transfers.CounterpartyInfoV3,
        balanceAccountId: String? = nil,
        description: String? = nil,
        executionDate: Adyen.Transfers.ExecutionDate? = nil,
        paymentInstrumentId: String? = nil,
        priorities: [AdyenTransfersContracts.API.Transfers.Request.Create.Priorities]? = nil,
        priority: AdyenTransfersContracts.API.Transfers.Request.Create.Priority? = nil,
        reference: String? = nil,
        referenceForBeneficiary: String? = nil,
        review: Adyen.Transfers.TransferRequestReview? = nil,
        type: AdyenTransfersContracts.API.Transfers.Request.Create.TypeValue? = nil,
        ultimateParty: Adyen.Transfers.UltimatePartyIdentification? = nil,
        idempotencyKey: String? = nil,
        wwwAuthenticate: String? = nil
    ) async throws(Adyen.Transfers.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Transfers.Transfer> {
        try await self.contract.transfers.create(
            AdyenTransfersContracts.API.Transfers.Request.CreateHeaders(idempotencyKey: idempotencyKey, wwwAuthenticate: wwwAuthenticate),
            AdyenTransfersContracts.API.Transfers.Request.Create(
                amount: amount,
                category: category,
                counterparty: counterparty,
                balanceAccountId: balanceAccountId,
                description: description,
                executionDate: executionDate,
                paymentInstrumentId: paymentInstrumentId,
                priorities: priorities,
                priority: priority,
                reference: reference,
                referenceForBeneficiary: referenceForBeneficiary,
                review: review,
                type: type,
                ultimateParty: ultimateParty
            )
        )
    }
}
