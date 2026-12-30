public import Adyen_Raise_Disputes_Types

extension Adyen.Raise.Disputes.Path {
    public struct Disputes: Sendable {
        package let contract: AdyenRaiseDisputesContracts.API
    }
}

extension Adyen.Raise.Disputes.Path {
    public var disputes: Adyen.Raise.Disputes.Path.Disputes { .init(contract: contract) }
}

extension Adyen.Raise.Disputes.Path.Disputes {
    public func list(
        status: String? = nil,
        paymentInstrument: String? = nil,
        createdSince: String? = nil,
        createdUntil: String? = nil,
        offset: String? = nil,
        limit: String? = nil
    ) async throws(Adyen.Raise.Disputes.Failure) -> [[Adyen.Raise.Disputes.DisputeResponse]] {
        try await self.contract.disputes.list(
            AdyenRaiseDisputesContracts.API.Disputes.Request.ListQuery(
                status: status,
                paymentInstrument: paymentInstrument,
                createdSince: createdSince,
                createdUntil: createdUntil,
                offset: offset,
                limit: limit
            )
        )
    }

    public func create(
        transactionId: String,
        type: String,
        cancelledInfo: Adyen.Raise.Disputes.CancelledInfo? = nil,
        description: String? = nil,
        disputedAmount: Adyen.Raise.Disputes.Amount? = nil,
        duplicateInfo: Adyen.Raise.Disputes.DuplicateInfo? = nil,
        fraudInfo: Adyen.Raise.Disputes.FraudInfo? = nil,
        notAsDescribedInfo: Adyen.Raise.Disputes.NotAsDescribedInfo? = nil,
        notDeliveredInfo: Adyen.Raise.Disputes.NotDeliveredInfo? = nil,
        otherInfo: Adyen.Raise.Disputes.OtherInfo? = nil,
        status: AdyenRaiseDisputesContracts.API.Disputes.Request.Create.Status? = nil
    ) async throws(Adyen.Raise.Disputes.Failure) -> Adyen.Raise.Disputes.DisputeResponse {
        try await self.contract.disputes.create(
            AdyenRaiseDisputesContracts.API.Disputes.Request.Create(
                transactionId: transactionId,
                type: type,
                cancelledInfo: cancelledInfo,
                description: description,
                disputedAmount: disputedAmount,
                duplicateInfo: duplicateInfo,
                fraudInfo: fraudInfo,
                notAsDescribedInfo: notAsDescribedInfo,
                notDeliveredInfo: notDeliveredInfo,
                otherInfo: otherInfo,
                status: status
            )
        )
    }
}
