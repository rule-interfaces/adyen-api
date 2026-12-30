public import Adyen_Platforms_Fund_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Fund.Path {
    public struct AccountHolderBalance: Sendable {
        package let contract: AdyenPlatformsFundContracts.API
    }
}

extension Adyen.Platforms.Fund.Path {
    public var accountHolderBalance: Adyen.Platforms.Fund.Path.AccountHolderBalance { .init(contract: contract) }
}

extension Adyen.Platforms.Fund.Path.AccountHolderBalance {
    public func get(accountHolderCode: String) async throws(Adyen.Platforms.Fund.Failure) -> Adyen.Platforms.Fund.AccountHolderBalanceResponse {
        try await self.contract.accountHolderBalance.get(AdyenPlatformsFundContracts.API.AccountHolderBalance.Request.Get(accountHolderCode: accountHolderCode)).body
    }

    public func getReply(accountHolderCode: String) async throws(Adyen.Platforms.Fund.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Fund.AccountHolderBalanceResponse> {
        try await self.contract.accountHolderBalance.get(AdyenPlatformsFundContracts.API.AccountHolderBalance.Request.Get(accountHolderCode: accountHolderCode))
    }
}
