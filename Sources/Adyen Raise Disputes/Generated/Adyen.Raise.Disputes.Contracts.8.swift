public import Adyen_Raise_Disputes_Types

extension Adyen.Raise.Disputes.Path.Dispute {
    public struct Attachment: Sendable {
        package let contract: AdyenRaiseDisputesContracts.API
        package let disputeId: String
        package let attachmentId: String
    }
}

extension Adyen.Raise.Disputes.Path.Dispute {
    public func attachment(_ attachmentId: String) -> Adyen.Raise.Disputes.Path.Dispute.Attachment { .init(contract: contract, disputeId: disputeId, attachmentId: attachmentId) }
}

extension Adyen.Raise.Disputes.Path.Dispute.Attachment {
    public func get() async throws(Adyen.Raise.Disputes.Failure) -> Adyen.Raise.Disputes.DisputeAttachment {
        try await self.contract.disputes.attachments.get(disputeId: self.disputeId, attachmentId: self.attachmentId)
    }

    public func delete() async throws(Adyen.Raise.Disputes.Failure) { try await self.contract.disputes.attachments.delete(disputeId: self.disputeId, attachmentId: self.attachmentId) }
}
