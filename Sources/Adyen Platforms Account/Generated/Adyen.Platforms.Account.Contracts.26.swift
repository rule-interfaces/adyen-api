public import Adyen_Platforms_Account_Types

extension Adyen.Platforms.Account.Path {
    public struct CloseStores: Sendable {
        package let contract: AdyenPlatformsAccountContracts.API
    }
}

extension Adyen.Platforms.Account.Path {
    public var closeStores: Adyen.Platforms.Account.Path.CloseStores { .init(contract: contract) }
}

extension Adyen.Platforms.Account.Path.CloseStores {
    public func callAsFunction(accountHolderCode: String, stores: [String]) async throws(Adyen.Platforms.Account.Failure) -> Adyen.Platforms.Account.GenericResponse {
        try await self.contract.closeStores(AdyenPlatformsAccountContracts.API.CloseStores.RequestValues.CallAsFunction(accountHolderCode: accountHolderCode, stores: stores))
    }
}
