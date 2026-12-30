import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant.ApiCredential {
    public struct AllowedOrigins: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let apiCredentialId: String
    }
}

extension Adyen.Management.Path.Merchant.ApiCredential {
    public var allowedOrigins: Adyen.Management.Path.Merchant.ApiCredential.AllowedOrigins { .init(contract: contract, merchantId: merchantId, apiCredentialId: apiCredentialId) }
}

extension Adyen.Management.Path.Merchant.ApiCredential.AllowedOrigins {
    public func list() async throws(Adyen.Management.Failure) -> Adyen.Management.AllowedOriginsResponse {
        try await self.contract.merchants.apiCredentials.allowedOrigins.list(merchantId: self.merchantId, apiCredentialId: self.apiCredentialId)
    }

    public func create(domain: String, links: Adyen.Management.Links? = nil, id: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.AllowedOrigin {
        try await self.contract.merchants.apiCredentials.allowedOrigins.create(
            merchantId: self.merchantId,
            apiCredentialId: self.apiCredentialId,
            AdyenManagementContracts2.Merchants.ApiCredentials.AllowedOrigins.Request.Create(domain: domain, links: links, id: id)
        )
    }
}
