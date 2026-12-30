public import Adyen_Platforms_Account_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Account.Path {
    public struct CloseAccountHolder: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var closeAccountHolder: Adyen.Platforms.Account.Path.CloseAccountHolder { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.CloseAccountHolder {
    public func callAsFunction(accountHolderCode: String) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.CloseAccountHolderResponse {
        try await self.contract.closeAccountHolder(AdyenPlatformsAccountContracts.API.CloseAccountHolder.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode)).body
    }

    public func reply(accountHolderCode: String) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.CloseAccountHolderResponse> {
        try await self.contract.closeAccountHolder(AdyenPlatformsAccountContracts.API.CloseAccountHolder.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode))
    }
}
