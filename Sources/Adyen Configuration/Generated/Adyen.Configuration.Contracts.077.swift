public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.AccountHolder {
    public struct TransactionRules: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let id: String
    }
}

extension Adyen.Configuration.Path.AccountHolder {
    public var transactionRules: Adyen.Configuration.Path.AccountHolder.TransactionRules { .init(contract: contract, id: id) }
}

extension Adyen.Configuration.Path.AccountHolder.TransactionRules {
    public func list() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.TransactionRulesResponse { try await self.contract.accountHolders.transactionRules.list(id: self.id) }
}
