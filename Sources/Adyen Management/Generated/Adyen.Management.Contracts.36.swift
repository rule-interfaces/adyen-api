import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company.ApiCredential {
    public struct AllowedOrigin: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
        package let apiCredentialId: String
        package let originId: String
    }
}

extension Adyen.Management.Path.Company.ApiCredential {
    public func allowedOrigin(_ originId: String) -> Adyen.Management.Path.Company.ApiCredential.AllowedOrigin {
        .init(contract: contract, companyId: companyId, apiCredentialId: apiCredentialId, originId: originId)
    }
}

extension Adyen.Management.Path.Company.ApiCredential.AllowedOrigin {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.AllowedOrigin {
        try await self.contract.companies.apiCredentials.allowedOrigins.get(companyId: self.companyId, apiCredentialId: self.apiCredentialId, originId: self.originId)
    }

    public func delete() async throws(Adyen.Management.Failure) {
        try await self.contract.companies.apiCredentials.allowedOrigins.delete(companyId: self.companyId, apiCredentialId: self.apiCredentialId, originId: self.originId)
    }
}
