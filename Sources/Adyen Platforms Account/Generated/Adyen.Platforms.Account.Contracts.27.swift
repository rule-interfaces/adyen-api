public import Adyen_Platforms_Account_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Account.Path {
    public struct CreateAccount: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var createAccount: Adyen.Platforms.Account.Path.CreateAccount { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.CreateAccount {
    public func callAsFunction(
        accountHolderCode: String,
        bankAccountUuid: String? = nil,
        description: String? = nil,
        metadata: [String: String]? = nil,
        payoutMethodCode: String? = nil,
        payoutSchedule: AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues.CallAsFunction.PayoutSchedule? = nil,
        payoutScheduleReason: String? = nil,
        payoutSpeed: AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues.CallAsFunction.PayoutSpeed? = nil
    ) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.CreateAccountResponse {
        try await self.contract.createAccount(
            AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues.CallAsFunction(
                accountHolderCode: accountHolderCode,
                bankAccountUuid: bankAccountUuid,
                description: description,
                metadata: metadata,
                payoutMethodCode: payoutMethodCode,
                payoutSchedule: payoutSchedule,
                payoutScheduleReason: payoutScheduleReason,
                payoutSpeed: payoutSpeed
            )
        ).body
    }

    public func reply(
        accountHolderCode: String,
        bankAccountUuid: String? = nil,
        description: String? = nil,
        metadata: [String: String]? = nil,
        payoutMethodCode: String? = nil,
        payoutSchedule: AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues.CallAsFunction.PayoutSchedule? = nil,
        payoutScheduleReason: String? = nil,
        payoutSpeed: AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues.CallAsFunction.PayoutSpeed? = nil
    ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.CreateAccountResponse> {
        try await self.contract.createAccount(
            AdyenPlatformsAccountContracts.API.CreateAccount.RequestValues.CallAsFunction(
                accountHolderCode: accountHolderCode,
                bankAccountUuid: bankAccountUuid,
                description: description,
                metadata: metadata,
                payoutMethodCode: payoutMethodCode,
                payoutSchedule: payoutSchedule,
                payoutScheduleReason: payoutScheduleReason,
                payoutSpeed: payoutSpeed
            )
        )
    }
}
