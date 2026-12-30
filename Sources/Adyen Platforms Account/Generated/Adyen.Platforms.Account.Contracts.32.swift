public import Adyen_Platforms_Account_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Account.Path {
    public struct DeleteShareholders: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var deleteShareholders: Adyen.Platforms.Account.Path.DeleteShareholders { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.DeleteShareholders {
    public func callAsFunction(accountHolderCode: String, shareholderCodes: [String]) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.GenericResponse {
        try await self.contract.deleteShareholders(
            AdyenPlatformsAccountContracts.API.DeleteShareholders.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, shareholderCodes: shareholderCodes)
        ).body
    }

    public func reply(
        accountHolderCode: String,
        shareholderCodes: [String]
    ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.GenericResponse> {
        try await self.contract.deleteShareholders(
            AdyenPlatformsAccountContracts.API.DeleteShareholders.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, shareholderCodes: shareholderCodes)
        )
    }
}
