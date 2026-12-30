import Adyen_Management_Contracts_2
public import Adyen_Management_Types

extension Adyen.Management.Path.Merchant {
    public struct User: Sendable {
        package let contract: AdyenManagementContracts.API
        package let merchantId: String
        package let userId: String
    }
}

extension Adyen.Management.Path.Merchant {
    public func user(_ userId: String) -> Adyen.Management.Path.Merchant.User { .init(contract: contract, merchantId: merchantId, userId: userId) }
}

extension Adyen.Management.Path.Merchant.User {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.User { try await self.contract.merchants.users.get(merchantId: self.merchantId, userId: self.userId) }

    public func update(
        accountGroups: [String]? = nil,
        active: Bool? = nil,
        email: String? = nil,
        loginMethod: String? = nil,
        name: Adyen.Management.Name2? = nil,
        roles: [String]? = nil,
        timeZoneCode: String? = nil
    ) async throws(Adyen.Management.Failure) -> Adyen.Management.User {
        try await self.contract.merchants.users.update(
            merchantId: self.merchantId,
            userId: self.userId,
            AdyenManagementContracts2.Merchants.Users.Request.Update(
                accountGroups: accountGroups,
                active: active,
                email: email,
                loginMethod: loginMethod,
                name: name,
                roles: roles,
                timeZoneCode: timeZoneCode
            )
        )
    }
}
