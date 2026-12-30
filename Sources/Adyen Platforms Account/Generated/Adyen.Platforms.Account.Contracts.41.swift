public import Adyen_Platforms_Account_Types
public import HTTP
public import HTTP_Router_Reply

extension Adyen.Platforms.Account.Path {
    public struct UpdateAccountHolderState: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var updateAccountHolderState: Adyen.Platforms.Account.Path.UpdateAccountHolderState { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.UpdateAccountHolderState {
    public func callAsFunction(
        accountHolderCode: String,
        disable: Bool,
        stateType: AdyenPlatformsAccountContracts.API.UpdateAccountHolderState.RequestValues.CallAsFunction.StateType,
        reason: String? = nil
    ) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.GetAccountHolderStatusResponse {
        try await self.contract.updateAccountHolderState(
            AdyenPlatformsAccountContracts.API.UpdateAccountHolderState.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, disable: disable, stateType: stateType, reason: reason)
        ).body
    }

    public func reply(
        accountHolderCode: String,
        disable: Bool,
        stateType: AdyenPlatformsAccountContracts.API.UpdateAccountHolderState.RequestValues.CallAsFunction.StateType,
        reason: String? = nil
    ) async throws(Adyen.Platforms.Account.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Adyen.Platforms.Account.GetAccountHolderStatusResponse> {
        try await self.contract.updateAccountHolderState(
            AdyenPlatformsAccountContracts.API.UpdateAccountHolderState.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, disable: disable, stateType: stateType, reason: reason)
        )
    }
}
