import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant.ApiCredential {
    public struct AllowedOrigin: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let apiCredentialId: String
        package let originId: String
    }
}

extension Adyen.Management.Path.Merchant.ApiCredential {
    public func allowedOrigin(_ originId: String) -> Adyen.Management.Path.Merchant.ApiCredential.AllowedOrigin {
        .init(contract: contract, merchantId: merchantId, apiCredentialId: apiCredentialId, originId: originId)
    }
}

extension Adyen.Management.Path.Merchant.ApiCredential.AllowedOrigin {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.AllowedOrigin {
        try await self.contract.merchants.apiCredentials.allowedOrigins.get(merchantId: self.merchantId, apiCredentialId: self.apiCredentialId, originId: self.originId)
    }

    public func delete() async throws(Adyen.Management.Failure) {
        try await self.contract.merchants.apiCredentials.allowedOrigins.delete(merchantId: self.merchantId, apiCredentialId: self.apiCredentialId, originId: self.originId)
    }
}
