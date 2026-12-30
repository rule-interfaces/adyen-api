public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path.LegalEntity {
    public struct AcceptedTermsOfServiceDocument: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
    }
}

extension Adyen.Legal.Entity.Path.LegalEntity {
    public var acceptedTermsOfServiceDocument: Adyen.Legal.Entity.Path.LegalEntity.AcceptedTermsOfServiceDocument { .init(contract: contract, id: id) }
}
