public import Adyen_Platforms_Fund_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Fund.Path {
    public struct DebitAccountHolder: Sendable {
        package let contract: AdyenPlatformsFundContracts.API
    }
}

extension Adyen.Platforms.Fund.Path {
    public var debitAccountHolder: Adyen.Platforms.Fund.Path.DebitAccountHolder { .init(contract: contract) }
}

extension Adyen.Platforms.Fund.Path.DebitAccountHolder {
    public func callAsFunction(
        accountHolderCode: String,
        amount: Adyen.Platforms.Fund.Amount,
        bankAccountUuid: String,
        merchantAccount: String,
        splits: [Adyen.Platforms.Fund.Split],
        description: String? = nil
    ) async throws(Adyen.Platforms.Fund.Failure) -> Adyen.Platforms.Fund.DebitAccountHolderResponse {
        try await self.contract.debitAccountHolder(
            AdyenPlatformsFundContracts.API.DebitAccountHolder.RequestValues.CallAsFunction(
                accountHolderCode: accountHolderCode,
                amount: amount,
                bankAccountUuid: bankAccountUuid,
                merchantAccount: merchantAccount,
                splits: splits,
                description: description
            )
        ).body
    }

    public func reply(
        accountHolderCode: String,
        amount: Adyen.Platforms.Fund.Amount,
        bankAccountUuid: String,
        merchantAccount: String,
        splits: [Adyen.Platforms.Fund.Split],
        description: String? = nil
    ) async throws(Adyen.Platforms.Fund.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Fund.DebitAccountHolderResponse> {
        try await self.contract.debitAccountHolder(
            AdyenPlatformsFundContracts.API.DebitAccountHolder.RequestValues.CallAsFunction(
                accountHolderCode: accountHolderCode,
                amount: amount,
                bankAccountUuid: bankAccountUuid,
                merchantAccount: merchantAccount,
                splits: splits,
                description: description
            )
        )
    }
}
