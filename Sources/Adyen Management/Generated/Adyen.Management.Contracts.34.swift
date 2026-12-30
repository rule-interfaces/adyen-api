import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct ApiCredential: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
        package let apiCredentialId: String
    }
}

extension Adyen.Management.Path.Company {
    public func apiCredential(_ apiCredentialId: String) -> Adyen.Management.Path.Company.ApiCredential { .init(contract: contract, companyId: companyId, apiCredentialId: apiCredentialId) }
}

extension Adyen.Management.Path.Company.ApiCredential {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.CompanyApiCredential {
        try await self.contract.companies.apiCredentials.get(companyId: self.companyId, apiCredentialId: self.apiCredentialId)
    }

    public func update(
        active: Bool? = nil,
        allowedOrigins: [String]? = nil,
        associatedMerchantAccounts: [String]? = nil,
        description: String? = nil,
        roles: [String]? = nil,
        subjectDn: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.CompanyApiCredential {
        try await self.contract.companies.apiCredentials.update(
            companyId: self.companyId,
            apiCredentialId: self.apiCredentialId,
            AdyenManagementContracts1.Companies.ApiCredentials.Request.Update(
                active: active,
                allowedOrigins: allowedOrigins,
                associatedMerchantAccounts: associatedMerchantAccounts,
                description: description,
                roles: roles,
                subjectDn: subjectDn
            )
        )
    }

    public func generateApiKey() async throws(Adyen.Management.Failure) -> Adyen.Management.GenerateApiKeyResponse {
        try await self.contract.companies.apiCredentials.generateApiKey(companyId: self.companyId, apiCredentialId: self.apiCredentialId)
    }

    public func generateClientKey() async throws(Adyen.Management.Failure) -> Adyen.Management.GenerateClientKeyResponse {
        try await self.contract.companies.apiCredentials.generateClientKey(companyId: self.companyId, apiCredentialId: self.apiCredentialId)
    }
}
