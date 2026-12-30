import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct Users: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public var users: Adyen.Management.Path.Merchant.Users { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Management.Path.Merchant.Users {
    public func list(pageNumber: Int32? = nil, pageSize: Int32? = nil, username: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.ListMerchantUsersResponse {
        try await self.contract.merchants.users.list(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.Users.Request.ListQuery(pageNumber: pageNumber, pageSize: pageSize, username: username)
        )
    }

    public func create(
        email: String,
        name: Adyen.Management.Name,
        username: String,
        accountGroups: [String]? = nil,
        loginMethod: String? = nil,
        roles: [String]? = nil,
        timeZoneCode: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.CreateUserResponse {
        try await self.contract.merchants.users.create(
            merchantId: self.merchantId,
            AdyenManagementContracts2.Merchants.Users.Request.Create(
                email: email,
                name: name,
                username: username,
                accountGroups: accountGroups,
                loginMethod: loginMethod,
                roles: roles,
                timeZoneCode: timeZoneCode
            )
        )
    }
}
