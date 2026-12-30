import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct ApiCredential: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let apiCredentialId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public func apiCredential(_ apiCredentialId: String) -> Adyen.Management.Path.Merchant.ApiCredential { .init(contract: contract, merchantId: merchantId, apiCredentialId: apiCredentialId) }
}

extension Adyen.Management.Path.Merchant.ApiCredential {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.ApiCredential {
        try await self.contract.merchants.apiCredentials.get(merchantId: self.merchantId, apiCredentialId: self.apiCredentialId)
    }

    public func update(
        active: Bool? = nil,
        allowedOrigins: [String]? = nil,
        description: String? = nil,
        roles: [String]? = nil,
        subjectDn: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.ApiCredential {
        try await self.contract.merchants.apiCredentials.update(
            merchantId: self.merchantId,
            apiCredentialId: self.apiCredentialId,
            AdyenManagementContracts2.Merchants.ApiCredentials.Request.Update(active: active, allowedOrigins: allowedOrigins, description: description, roles: roles, subjectDn: subjectDn)
        )
    }

    public func generateApiKey() async throws(Adyen.Management.Failure) -> Adyen.Management.GenerateApiKeyResponse {
        try await self.contract.merchants.apiCredentials.generateApiKey(merchantId: self.merchantId, apiCredentialId: self.apiCredentialId)
    }

    public func generateClientKey() async throws(Adyen.Management.Failure) -> Adyen.Management.GenerateClientKeyResponse {
        try await self.contract.merchants.apiCredentials.generateClientKey(merchantId: self.merchantId, apiCredentialId: self.apiCredentialId)
    }
}
