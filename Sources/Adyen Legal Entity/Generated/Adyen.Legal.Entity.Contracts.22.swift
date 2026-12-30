public import Adyen_Legal_Entity_Types

extension Adyen.Legal.Entity.Path {
    public struct BusinessLine: Sendable {
        package let contract: AdyenLegalEntityContracts.API
        package let id: String
    }
}

extension Adyen.Legal.Entity.Path {
    public func businessLine(_ id: String) -> Adyen.Legal.Entity.Path.BusinessLine { .init(contract: contract, id: id) }
}

extension Adyen.Legal.Entity.Path.BusinessLine {
    public func get() async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.BusinessLine { try await self.contract.businessLines.get(id: self.id) }

    public func update(
        industryCode: String? = nil,
        industryCodeDescription: String? = nil,
        salesChannels: [String]? = nil,
        sourceOfFunds: Adyen.Legal.Entity.SourceOfFunds? = nil,
        webData: [Adyen.Legal.Entity.WebData]? = nil,
        webDataExemption: Adyen.Legal.Entity.WebDataExemption? = nil
    ) async throws(Adyen.Legal.Entity.Failure) -> Adyen.Legal.Entity.BusinessLine {
        try await self.contract.businessLines.update(
            id: self.id,
            AdyenLegalEntityContracts.API.BusinessLines.Request.Update(
                industryCode: industryCode,
                industryCodeDescription: industryCodeDescription,
                salesChannels: salesChannels,
                sourceOfFunds: sourceOfFunds,
                webData: webData,
                webDataExemption: webDataExemption
            )
        )
    }

    public func delete() async throws(Adyen.Legal.Entity.Failure) { try await self.contract.businessLines.delete(id: self.id) }
}
