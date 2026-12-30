public import Adyen_Platforms_Account_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Account.Path {
    public struct DeleteBankAccounts: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var deleteBankAccounts: Adyen.Platforms.Account.Path.DeleteBankAccounts { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.DeleteBankAccounts {
    public func callAsFunction(accountHolderCode: String, bankAccountUuids: [String]) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.GenericResponse {
        try await self.contract.deleteBankAccounts(
            AdyenPlatformsAccountContracts.API.DeleteBankAccounts.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, bankAccountUuids: bankAccountUuids)
        ).body
    }

    public func reply(
        accountHolderCode: String,
        bankAccountUuids: [String]
    ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.GenericResponse> {
        try await self.contract.deleteBankAccounts(
            AdyenPlatformsAccountContracts.API.DeleteBankAccounts.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, bankAccountUuids: bankAccountUuids)
        )
    }
}
