import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct Users: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
    }
}

extension Adyen.Management.Path.Company {
    public var users: Adyen.Management.Path.Company.Users { .init(contract: contract, companyId: companyId) }
}

extension Adyen.Management.Path.Company.Users {
    public func list(pageNumber: Int32? = nil, pageSize: Int32? = nil, username: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.ListCompanyUsersResponse {
        try await self.contract.companies.users.list(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.Users.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize, username: username)
        )
    }

    public func create(
        email: String,
        name: Adyen.Management.Name,
        username: String,
        accountAccess: Adyen.Management.AccountAccess? = nil,
        accountGroups: [String]? = nil,
        associatedMerchantAccounts: [String]? = nil,
        loginMethod: String? = nil,
        roles: [String]? = nil,
        timeZoneCode: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.CreateCompanyUserResponse {
        try await self.contract.companies.users.create(
            companyId: self.companyId,
            AdyenManagementContracts1.Companies.Users.Request.Create(
                email: email,
                name: name,
                username: username,
                accountAccess: accountAccess,
                accountGroups: accountGroups,
                associatedMerchantAccounts: associatedMerchantAccounts,
                loginMethod: loginMethod,
                roles: roles,
                timeZoneCode: timeZoneCode
            )
        )
    }
}
