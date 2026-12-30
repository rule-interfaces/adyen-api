public import Adyen_Platforms_Account_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Account.Path {
    public struct CheckAccountHolder: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var checkAccountHolder: Adyen.Platforms.Account.Path.CheckAccountHolder { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.CheckAccountHolder {
    public func callAsFunction(
        accountHolderCode: String,
        accountStateType: AdyenPlatformsAccountContracts.API.CheckAccountHolder.RequestValues.CallAsFunction.AccountStateType,
        tier: Int32
    ) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.GenericResponse {
        try await self.contract.checkAccountHolder(
            AdyenPlatformsAccountContracts.API.CheckAccountHolder.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, accountStateType: accountStateType, tier: tier)
        ).body
    }

    public func reply(
        accountHolderCode: String,
        accountStateType: AdyenPlatformsAccountContracts.API.CheckAccountHolder.RequestValues.CallAsFunction.AccountStateType,
        tier: Int32
    ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.GenericResponse> {
        try await self.contract.checkAccountHolder(
            AdyenPlatformsAccountContracts.API.CheckAccountHolder.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, accountStateType: accountStateType, tier: tier)
        )
    }
}
