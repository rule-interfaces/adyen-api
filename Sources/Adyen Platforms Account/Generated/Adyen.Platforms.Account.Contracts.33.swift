public import Adyen_Platforms_Account_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Account.Path {
    public struct DeleteSignatories: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var deleteSignatories: Adyen.Platforms.Account.Path.DeleteSignatories { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.DeleteSignatories {
    public func callAsFunction(accountHolderCode: String, signatoryCodes: [String]) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.GenericResponse {
        try await self.contract.deleteSignatories(
            AdyenPlatformsAccountContracts.API.DeleteSignatories.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, signatoryCodes: signatoryCodes)
        ).body
    }

    public func reply(
        accountHolderCode: String,
        signatoryCodes: [String]
    ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.GenericResponse> {
        try await self.contract.deleteSignatories(
            AdyenPlatformsAccountContracts.API.DeleteSignatories.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, signatoryCodes: signatoryCodes)
        )
    }
}
