public import Adyen_Platforms_Account_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Account.Path {
    public struct GetAccountHolder: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var getAccountHolder: Adyen.Platforms.Account.Path.GetAccountHolder { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.GetAccountHolder {
    public func callAsFunction(
        accountCode: String? = nil,
        accountHolderCode: String? = nil,
        showDetails: Bool? = nil
    ) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.GetAccountHolderResponse {
        try await self.contract.getAccountHolder(
            AdyenPlatformsAccountContracts.API.GetAccountHolder.RequestValues.CallAsFunction(accountCode: accountCode, accountHolderCode: accountHolderCode, showDetails: showDetails)
        ).body
    }

    public func reply(
        accountCode: String? = nil,
        accountHolderCode: String? = nil,
        showDetails: Bool? = nil
    ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.GetAccountHolderResponse> {
        try await self.contract.getAccountHolder(
            AdyenPlatformsAccountContracts.API.GetAccountHolder.RequestValues.CallAsFunction(accountCode: accountCode, accountHolderCode: accountHolderCode, showDetails: showDetails)
        )
    }
}
