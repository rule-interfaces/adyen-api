public import Adyen_Platforms_Account_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Account.Path {
    public struct CloseAccount: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var closeAccount: Adyen.Platforms.Account.Path.CloseAccount { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.CloseAccount {
    public func callAsFunction(accountCode: String) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.CloseAccountResponse {
        try await self.contract.closeAccount(AdyenPlatformsAccountContracts.API.CloseAccount.RequestValues.CallAsFunction(accountCode: accountCode)).body
    }

    public func reply(accountCode: String) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.CloseAccountResponse> {
        try await self.contract.closeAccount(AdyenPlatformsAccountContracts.API.CloseAccount.RequestValues.CallAsFunction(accountCode: accountCode))
    }
}
