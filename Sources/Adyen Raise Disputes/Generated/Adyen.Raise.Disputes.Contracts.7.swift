public import Adyen_Raise_Disputes_Types

extension Adyen.Raise.Disputes.Path.Dispute {
    public struct Attachments: Sendable {
        package let contract: AdyenRaiseDisputesContracts.API
        package let disputeId: String
    }
}

extension Adyen.Raise.Disputes.Path.Dispute {
    public var attachments: Adyen.Raise.Disputes.Path.Dispute.Attachments { .init(contract: contract, disputeId: disputeId) }
}

extension Adyen.Raise.Disputes.Path.Dispute.Attachments {
    public func list() async throws(Adyen.Raise.Disputes.Failure) -> [Adyen.Raise.Disputes.DisputeAttachment] { try await self.contract.disputes.attachments.list(disputeId: self.disputeId) }

    public func create(
        attachmentType: AdyenRaiseDisputesContracts.API.Disputes.Attachments.Request.Create.AttachmentType,
        content: String,
        fileName: String,
        id: String? = nil
    ) async throws(Adyen.Raise.Disputes.Failure) -> Adyen.Raise.Disputes.AttachDocumentResponse {
        try await self.contract.disputes.attachments.create(
            disputeId: self.disputeId,
            AdyenRaiseDisputesContracts.API.Disputes.Attachments.Request.Create(attachmentType: attachmentType, content: content, fileName: fileName, id: id)
        )
    }
}
