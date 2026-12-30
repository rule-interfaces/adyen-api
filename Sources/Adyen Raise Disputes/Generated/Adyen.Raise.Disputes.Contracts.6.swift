public import Adyen_Raise_Disputes_Types

extension Adyen.Raise.Disputes.Path {
    public struct Dispute: Sendable {
        package let contract: AdyenRaiseDisputesContracts.API
        package let disputeId: String
    }
}

extension Adyen.Raise.Disputes.Path {
    public func dispute(_ disputeId: String) -> Adyen.Raise.Disputes.Path.Dispute { .init(contract: contract, disputeId: disputeId) }
}

extension Adyen.Raise.Disputes.Path.Dispute {
    public func get() async throws(Adyen.Raise.Disputes.Failure) -> Adyen.Raise.Disputes.DisputeResponse { try await self.contract.disputes.get(disputeId: self.disputeId) }

    public func update(
        cancelledInfo: Adyen.Raise.Disputes.CancelledInfoUpdate? = nil,
        duplicateInfo: Adyen.Raise.Disputes.PatchableDuplicateInfo? = nil,
        fraudInfo: Adyen.Raise.Disputes.PatchableFraudInfo? = nil,
        notAsDescribedInfo: Adyen.Raise.Disputes.NotAsDescribedInfoUpdate? = nil,
        notDeliveredInfo: Adyen.Raise.Disputes.PatchableNotDeliveredInfo? = nil,
        otherInfo: Adyen.Raise.Disputes.PatchableOtherInfo? = nil,
        status: AdyenRaiseDisputesContracts.API.Disputes.Request.Update.Status? = nil
    ) async throws(Adyen.Raise.Disputes.Failure) -> Adyen.Raise.Disputes.DisputeResponse {
        try await self.contract.disputes.update(
            disputeId: self.disputeId,
            AdyenRaiseDisputesContracts.API.Disputes.Request.Update(
                cancelledInfo: cancelledInfo,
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
