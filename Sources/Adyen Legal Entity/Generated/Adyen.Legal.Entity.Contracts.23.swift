public import Adyen_Legal_Entity_Types
public import Coder
public import IETF_RFC_3339

extension Adyen.Legal.Entity.Path {
    public struct Document: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
    }
}

extension Adyen.Legal.Entity.Path {
    public func document(_ id: String) -> Adyen.Legal.Entity.Path.Document { .init(contract: contract, id: id) }
}

extension Adyen.Legal.Entity.Path.Document {
    public func get(skipContent: Bool? = nil) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.Document {
        try await self.contract.documents.get(id: self.id, AdyenLegalEntityContracts.API.Documents.Request.GetQuery(skipContent: skipContent))
    }

    public func update(
        description: String,
        type: AdyenLegalEntityContracts.API.Documents.Request.Update.TypeValue,
        attachment: Adyen.Legal.Entity.Attachment? = nil,
        attachments: [Adyen.Legal.Entity.Attachment]? = nil,
        creationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        expiryDate: String? = nil,
        fileName: String? = nil,
        id: String? = nil,
        issuerCountry: String? = nil,
        issuerState: String? = nil,
        modificationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        number: String? = nil,
        owner: Adyen.Legal.Entity.OwnerEntity? = nil,
        xRequestedVerificationCode: String? = nil
    ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.Document {
        try await self.contract.documents.update(
            id: self.id,
            AdyenLegalEntityContracts.API.Documents.Request.UpdateHeaders(xRequestedVerificationCode: xRequestedVerificationCode),
            AdyenLegalEntityContracts.API.Documents.Request.Update(
                description: description,
                type: type,
                attachment: attachment,
                attachments: attachments,
                creationDate: creationDate,
                expiryDate: expiryDate,
                fileName: fileName,
                id: id,
                issuerCountry: issuerCountry,
                issuerState: issuerState,
                modificationDate: modificationDate,
                number: number,
                owner: owner
            )
        )
    }

    public func delete() async throws(Adyen.Legal.Entity.Failure) { try await self.contract.documents.delete(id: self.id) }
}
