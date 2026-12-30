import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct ApiCredentials: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company {
    public var apiCredentials: Adyen.Management.Path.Company.ApiCredentials { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.ApiCredentials {
    public func list(pageNumber: Int32? = nil, pageSize: Int32? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.ListCompanyApiCredentialsResponse {
        try await self.contract.companies.apiCredentials.list(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.ApiCredentials.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize)
        )
    }

    public func create(
        allowedOrigins: [String]? = nil,
        associatedMerchantAccounts: [String]? = nil,
        description: String? = nil,
        roles: [String]? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.CreateCompanyApiCredentialResponse {
        try await self.contract.companies.apiCredentials.create(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.ApiCredentials.Request.Create(
                allowedOrigins: allowedOrigins,
                associatedMerchantAccounts: associatedMerchantAccounts,
                description: description,
                roles: roles
            )
        )
    }
}
