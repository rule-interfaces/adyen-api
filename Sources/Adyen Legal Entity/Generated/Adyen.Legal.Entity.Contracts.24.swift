public import Adyen_Legal_Entity_Types
public import JSON

extension Adyen.Legal.Entity.Path {
    public struct LegalEntity: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
    }
}

extension Adyen.Legal.Entity.Path {
    public func legalEntity(_ id: String) -> Adyen.Legal.Entity.Path.LegalEntity { .init(contract: contract, id: id) }
}

extension Adyen.Legal.Entity.Path.LegalEntity {
    public func get() async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.LegalEntity { try await self.contract.legalEntities.get(id: self.id) }

    public func update(
        capabilities: [String: Adyen.Legal.Entity.LegalEntityCapability]? = nil,
        entityAssociations: [Adyen.Legal.Entity.LegalEntityAssociation]? = nil,
        individual: Adyen.Legal.Entity.Individual? = nil,
        organization: Adyen.Legal.Entity.Organization? = nil,
        reference: String? = nil,
        soleProprietorship: Adyen.Legal.Entity.SoleProprietorship? = nil,
        trust: Adyen.Legal.Entity.Trust? = nil,
        type: AdyenLegalEntityContracts.API.LegalEntities.Request.Update.TypeValue? = nil,
        unincorporatedPartnership: Adyen.Legal.Entity.UnincorporatedPartnership? = nil,
        verificationPlan: String? = nil,
        xRequestedVerificationCode: String? = nil
    ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.LegalEntity {
        try await self.contract.legalEntities.update(
            id: self.id,
            AdyenLegalEntityContracts.API.LegalEntities.Request.UpdateHeaders(xRequestedVerificationCode: xRequestedVerificationCode),
            AdyenLegalEntityContracts.API.LegalEntities.Request.Update(
                capabilities: capabilities,
                entityAssociations: entityAssociations,
                individual: individual,
                organization: organization,
                reference: reference,
                soleProprietorship: soleProprietorship,
                trust: trust,
                type: type,
                unincorporatedPartnership: unincorporatedPartnership,
                verificationPlan: verificationPlan
            )
        )
    }

    public func checkTaxElectronicDeliveryConsent() async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.CheckTaxElectronicDeliveryConsentResponse {
        try await self.contract.legalEntities.checkTaxElectronicDeliveryConsent(id: self.id)
    }

    public func checkVerificationErrors() async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.VerificationErrors {
        try await self.contract.legalEntities.checkVerificationErrors(id: self.id)
    }

    public func confirmDataReview() async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.DataReviewConfirmationResponse {
        try await self.contract.legalEntities.confirmDataReview(id: self.id)
    }

    public func createOnboardingLink(
        locale: String? = nil,
        redirectUrl: String? = nil,
        settings: Adyen.Legal.Entity.OnboardingLinkSettings? = nil,
        themeId: String? = nil
    ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.OnboardingLink {
        try await self.contract.legalEntities.createOnboardingLink(
            id: self.id,
            AdyenLegalEntityContracts.API.LegalEntities.Request.CreateOnboardingLink(locale: locale, redirectUrl: redirectUrl, settings: settings, themeId: themeId)
        )
    }

    public func setTaxElectronicDeliveryConsent(us1099k: Bool? = nil) async throws(Adyen.Legal.Entity.Failure) {
        try await self.contract.legalEntities.setTaxElectronicDeliveryConsent(id: self.id, AdyenLegalEntityContracts.API.LegalEntities.Request.SetTaxElectronicDeliveryConsent(us1099k: us1099k))
    }

    public func requestPeriodicReview() async throws(Adyen.Legal.Entity.Failure) -> JSON { try await self.contract.legalEntities.requestPeriodicReview(id: self.id) }
}
