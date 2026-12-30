public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.BalancePlatform {
    public struct TransactionRules: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let balancePlatformId: String
    }
}

extension Adyen.Configuration.Path.BalancePlatform {
    public var transactionRules: Adyen.Configuration.Path.BalancePlatform.TransactionRules { .init(contract: contract, balancePlatformId: balancePlatformId) }
}

extension Adyen.Configuration.Path.BalancePlatform.TransactionRules {
    public func list() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransactionRulesResponse {
        try await self.contract.balancePlatforms.transactionRules.list(balancePlatformId: self.balancePlatformId)
    }
}
