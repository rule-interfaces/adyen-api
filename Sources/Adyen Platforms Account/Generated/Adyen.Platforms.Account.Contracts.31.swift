public import Adyen_Platforms_Account_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Account.Path {
    public struct DeletePayoutMethods: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var deletePayoutMethods: Adyen.Platforms.Account.Path.DeletePayoutMethods { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.DeletePayoutMethods {
    public func callAsFunction(accountHolderCode: String, payoutMethodCodes: [String]) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.GenericResponse {
        try await self.contract.deletePayoutMethods(
            AdyenPlatformsAccountContracts.API.DeletePayoutMethods.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, payoutMethodCodes: payoutMethodCodes)
        ).body
    }

    public func reply(
        accountHolderCode: String,
        payoutMethodCodes: [String]
    ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.GenericResponse> {
        try await self.contract.deletePayoutMethods(
            AdyenPlatformsAccountContracts.API.DeletePayoutMethods.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, payoutMethodCodes: payoutMethodCodes)
        )
    }
}
