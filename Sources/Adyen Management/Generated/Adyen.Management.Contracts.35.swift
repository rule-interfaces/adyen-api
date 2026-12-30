import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company.ApiCredential {
    public struct AllowedOrigins: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
        package let apiCredentialId: String
    }
}

extension Adyen.Management.Path.Company.ApiCredential {
    public var allowedOrigins: Adyen.Management.Path.Company.ApiCredential.AllowedOrigins { .init(contract: contract, companyId: companyId, apiCredentialId: apiCredentialId) }
}

extension Adyen.Management.Path.Company.ApiCredential.AllowedOrigins {
    public func list() async throws(Adyen.Management.Failure) -> Adyen.Management.AllowedOriginsResponse {
        try await self.contract.companies.apiCredentials.allowedOrigins.list(companyId: self.companyId, apiCredentialId: self.apiCredentialId)
    }

    public func create(domain: String, links: Adyen.Management.Links? = nil, id: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.AllowedOrigin {
        try await self.contract.companies.apiCredentials.allowedOrigins.create(
            companyId: self.companyId,
            apiCredentialId: self.apiCredentialId,
            AdyenManagementContracts1.Companies.ApiCredentials.AllowedOrigins.Request.Create(domain: domain, links: links, id: id)
        )
    }
}
