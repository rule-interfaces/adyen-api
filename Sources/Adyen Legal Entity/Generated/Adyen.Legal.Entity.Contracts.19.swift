public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path {
    public struct LegalEntities: Sendable {
        package let contract: AdyenLegalEntityContracts.API
    }
}

extension Adyen.Legal.Entity.Path {
    public var legalEntities: Adyen.Legal.Entity.Path.LegalEntities { .init(contract: contract) }
}

extension Adyen.Legal.Entity.Path.LegalEntities {
    public func create(
        type: AdyenLegalEntityContracts.API.LegalEntities.Request.Create.TypeValue,
        capabilities: [String: Adyen.Legal.Entity.LegalEntityCapability]? = nil,
        entityAssociations: [Adyen.Legal.Entity.LegalEntityAssociation]? = nil,
        individual: Adyen.Legal.Entity.Individual? = nil,
        organization: Adyen.Legal.Entity.Organization? = nil,
        reference: String? = nil,
        soleProprietorship: Adyen.Legal.Entity.SoleProprietorship? = nil,
        trust: Adyen.Legal.Entity.Trust? = nil,
        unincorporatedPartnership: Adyen.Legal.Entity.UnincorporatedPartnership? = nil,
        verificationPlan: String? = nil,
        xRequestedVerificationCode: String? = nil
    ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.LegalEntity {
        try await self.contract.legalEntities.create(
            AdyenLegalEntityContracts.API.LegalEntities.Request.CreateHeaders(xRequestedVerificationCode: xRequestedVerificationCode),
            AdyenLegalEntityContracts.API.LegalEntities.Request.Create(
                type: type,
                capabilities: capabilities,
                entityAssociations: entityAssociations,
                individual: individual,
                organization: organization,
                reference: reference,
                soleProprietorship: soleProprietorship,
                trust: trust,
                unincorporatedPartnership: unincorporatedPartnership,
                verificationPlan: verificationPlan
            )
        )
    }
}
