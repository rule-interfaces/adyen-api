public import Adyen_Platforms_Account_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Account.Path {
    public struct UnSuspendAccountHolder: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var unSuspendAccountHolder: Adyen.Platforms.Account.Path.UnSuspendAccountHolder { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.UnSuspendAccountHolder {
    public func callAsFunction(accountHolderCode: String) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.UnSuspendAccountHolderResponse {
        try await self.contract.unSuspendAccountHolder(AdyenPlatformsAccountContracts.API.UnSuspendAccountHolder.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode)).body
    }

    public func reply(accountHolderCode: String) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.UnSuspendAccountHolderResponse> {
        try await self.contract.unSuspendAccountHolder(AdyenPlatformsAccountContracts.API.UnSuspendAccountHolder.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode))
    }
}
