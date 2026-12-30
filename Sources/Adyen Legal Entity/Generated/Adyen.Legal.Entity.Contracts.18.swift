public import Adyen_Legal_Entity_Types
public import Coder
public import IETF_RFC_3339

extension Adyen.Legal.Entity.Path {
    public struct Documents: Sendable {
        package let contract: AdyenLegalEntityContracts.API
    }
}

extension Adyen.Legal.Entity.Path {
    public var documents: Adyen.Legal.Entity.Path.Documents { .init(contract: contract) }
}

extension Adyen.Legal.Entity.Path.Documents {
    public func create(
        description: String,
        type: AdyenLegalEntityContracts.API.Documents.Request.Create.TypeValue,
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
        try await self.contract.documents.create(
            AdyenLegalEntityContracts.API.Documents.Request.CreateHeaders(xRequestedVerificationCode: xRequestedVerificationCode),
            AdyenLegalEntityContracts.API.Documents.Request.Create(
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
}
