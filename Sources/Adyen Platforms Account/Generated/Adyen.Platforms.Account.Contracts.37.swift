public import Adyen_Platforms_Account_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Account.Path {
    public struct SuspendAccountHolder: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var suspendAccountHolder: Adyen.Platforms.Account.Path.SuspendAccountHolder { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.SuspendAccountHolder {
    public func callAsFunction(accountHolderCode: String) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.SuspendAccountHolderResponse {
        try await self.contract.suspendAccountHolder(AdyenPlatformsAccountContracts.API.SuspendAccountHolder.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode)).body
    }

    public func reply(accountHolderCode: String) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.SuspendAccountHolderResponse> {
        try await self.contract.suspendAccountHolder(AdyenPlatformsAccountContracts.API.SuspendAccountHolder.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode))
    }
}
