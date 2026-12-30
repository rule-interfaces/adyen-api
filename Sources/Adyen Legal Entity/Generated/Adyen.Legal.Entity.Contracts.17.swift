public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path {
    public struct BusinessLines: Sendable {
        package let contract: AdyenLegalEntityContracts.API
    }
}

extension Adyen.Legal.Entity.Path {
    public var businessLines: Adyen.Legal.Entity.Path.BusinessLines { .init(contract: contract) }
}

extension Adyen.Legal.Entity.Path.BusinessLines {
    public func create(
        industryCode: String,
        legalEntityId: String,
        service: AdyenLegalEntityContracts.API.BusinessLines.Request.Create.Service,
        industryCodeDescription: String? = nil,
        salesChannels: [String]? = nil,
        sourceOfFunds: Adyen.Legal.Entity.SourceOfFunds? = nil,
        webData: [Adyen.Legal.Entity.WebData]? = nil,
        webDataExemption: Adyen.Legal.Entity.WebDataExemption? = nil
    ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.BusinessLine {
        try await self.contract.businessLines.create(
            AdyenLegalEntityContracts.API.BusinessLines.Request.Create(
                industryCode: industryCode,
                legalEntityId: legalEntityId,
                service: service,
                industryCodeDescription: industryCodeDescription,
                salesChannels: salesChannels,
                sourceOfFunds: sourceOfFunds,
                webData: webData,
                webDataExemption: webDataExemption
            )
        )
    }
}
