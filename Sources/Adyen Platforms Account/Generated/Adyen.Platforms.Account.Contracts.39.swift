public import Adyen_Platforms_Account_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Account.Path {
    public struct UpdateAccount: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var updateAccount: Adyen.Platforms.Account.Path.UpdateAccount { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.UpdateAccount {
    public func callAsFunction(
        accountCode: String,
        bankAccountUuid: String? = nil,
        description: String? = nil,
        metadata: [String: String]? = nil,
        payoutMethodCode: String? = nil,
        payoutSchedule: Adyen.Platforms.Account.UpdatePayoutScheduleRequest? = nil,
        payoutSpeed: AdyenPlatformsAccountContracts.API.UpdateAccount.RequestValues.CallAsFunction.PayoutSpeed? = nil
    ) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.UpdateAccountResponse {
        try await self.contract.updateAccount(
            AdyenPlatformsAccountContracts.API.UpdateAccount.RequestValues.CallAsFunction(
                accountCode: accountCode,
                bankAccountUuid: bankAccountUuid,
                description: description,
                metadata: metadata,
                payoutMethodCode: payoutMethodCode,
                payoutSchedule: payoutSchedule,
                payoutSpeed: payoutSpeed
            )
        ).body
    }

    public func reply(
        accountCode: String,
        bankAccountUuid: String? = nil,
        description: String? = nil,
        metadata: [String: String]? = nil,
        payoutMethodCode: String? = nil,
        payoutSchedule: Adyen.Platforms.Account.UpdatePayoutScheduleRequest? = nil,
        payoutSpeed: AdyenPlatformsAccountContracts.API.UpdateAccount.RequestValues.CallAsFunction.PayoutSpeed? = nil
    ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.UpdateAccountResponse> {
        try await self.contract.updateAccount(
            AdyenPlatformsAccountContracts.API.UpdateAccount.RequestValues.CallAsFunction(
                accountCode: accountCode,
                bankAccountUuid: bankAccountUuid,
                description: description,
                metadata: metadata,
                payoutMethodCode: payoutMethodCode,
                payoutSchedule: payoutSchedule,
                payoutSpeed: payoutSpeed
            )
        )
    }
}
