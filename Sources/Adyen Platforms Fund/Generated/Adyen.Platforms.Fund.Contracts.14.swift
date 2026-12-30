public import Adyen_Platforms_Fund_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Fund.Path {
    public struct PayoutAccountHolder: Sendable {
        package let contract: AdyenPlatformsFundContracts.API
    }
}

extension Adyen.Platforms.Fund.Path {
    public var payoutAccountHolder: Adyen.Platforms.Fund.Path.PayoutAccountHolder { .init(contract: contract) }
}

extension Adyen.Platforms.Fund.Path.PayoutAccountHolder {
    public func callAsFunction(
        accountCode: String,
        accountHolderCode: String,
        amount: Adyen.Platforms.Fund.Amount? = nil,
        bankAccountUuid: String? = nil,
        description: String? = nil,
        merchantReference: String? = nil,
        payoutMethodCode: String? = nil,
        payoutSpeed: AdyenPlatformsFundContracts.API.PayoutAccountHolder.RequestValues.CallAsFunction.PayoutSpeed? = nil
    ) async throws(Adyen.Platforms.Fund.Failure) -> Adyen.Platforms.Fund.PayoutAccountHolderResponse {
        try await self.contract.payoutAccountHolder(
            AdyenPlatformsFundContracts.API.PayoutAccountHolder.RequestValues.CallAsFunction(
                accountCode: accountCode,
                accountHolderCode: accountHolderCode,
                amount: amount,
                bankAccountUuid: bankAccountUuid,
                description: description,
                merchantReference: merchantReference,
                payoutMethodCode: payoutMethodCode,
                payoutSpeed: payoutSpeed
            )
        ).body
    }

    public func reply(
        accountCode: String,
        accountHolderCode: String,
        amount: Adyen.Platforms.Fund.Amount? = nil,
        bankAccountUuid: String? = nil,
        description: String? = nil,
        merchantReference: String? = nil,
        payoutMethodCode: String? = nil,
        payoutSpeed: AdyenPlatformsFundContracts.API.PayoutAccountHolder.RequestValues.CallAsFunction.PayoutSpeed? = nil
    ) async throws(Adyen.Platforms.Fund.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Fund.PayoutAccountHolderResponse> {
        try await self.contract.payoutAccountHolder(
            AdyenPlatformsFundContracts.API.PayoutAccountHolder.RequestValues.CallAsFunction(
                accountCode: accountCode,
                accountHolderCode: accountHolderCode,
                amount: amount,
                bankAccountUuid: bankAccountUuid,
                description: description,
                merchantReference: merchantReference,
                payoutMethodCode: payoutMethodCode,
                payoutSpeed: payoutSpeed
            )
        )
    }
}
