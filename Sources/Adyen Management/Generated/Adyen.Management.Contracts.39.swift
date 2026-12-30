import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Company {
    public struct User: Sendable {
        package let contract: AdyenManagementContracts.API
        package let companyId: String
        package let userId: String
    }
}

extension Adyen.Management.Path.Company {
    public func user(_ userId: String) -> Adyen.Management.Path.Company.User { .init(contract: contract, companyId: companyId, userId: userId) }
}

extension Adyen.Management.Path.Company.User {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.CompanyUser { try await self.contract.companies.users.get(companyId: self.companyId, userId: self.userId) }

    public func update(
        accountAccess: Adyen.Management.AccountAccess? = nil,
        accountGroups: [String]? = nil,
        active: Bool? = nil,
        associatedMerchantAccounts: [String]? = nil,
        email: String? = nil,
        loginMethod: String? = nil,
        name: Adyen.Management.Name2? = nil,
        roles: [String]? = nil,
        timeZoneCode: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.CompanyUser {
        try await self.contract.companies.users.update(
            companyId: self.companyId,
            userId: self.userId,
            AdyenManagementContracts1.Companies.Users.Request.Update(
                accountAccess: accountAccess,
                accountGroups: accountGroups,
                active: active,
                associatedMerchantAccounts: associatedMerchantAccounts,
                email: email,
                loginMethod: loginMethod,
                name: name,
                roles: roles,
                timeZoneCode: timeZoneCode
            )
        )
    }
}
