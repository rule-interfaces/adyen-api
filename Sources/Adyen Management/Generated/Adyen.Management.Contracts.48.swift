import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct ApiCredentials: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public var apiCredentials: Adyen.Management.Path.Merchant.ApiCredentials { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Management.Path.Merchant.ApiCredentials {
    public func list(pageNumber: Int32? = nil, pageSize: Int32? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.ListMerchantApiCredentialsResponse {
        try await self.contract.merchants.apiCredentials.list(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.ApiCredentials.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize)
        )
    }

    public func create(allowedOrigins: [String]? = nil, description: String? = nil, roles: [String]? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.CreateApiCredentialResponse {
        try await self.contract.merchants.apiCredentials.create(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.ApiCredentials.Request.Create(allowedOrigins: allowedOrigins, description: description, roles: roles)
        )
    }
}
