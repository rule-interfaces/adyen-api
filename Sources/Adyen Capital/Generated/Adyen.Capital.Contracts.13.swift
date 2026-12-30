public import Adyen_Capital_Types

extension Adyen.Capital.Path {
    public struct GrantAccount: Sendable {
        package let contract: AdyenCapitalContracts.API
        package let id: String
    }
}

extension Adyen.Capital.Path {
    public func grantAccount(_ id: String) -> Adyen.Capital.Path.GrantAccount { .init(contract: contract, id: id) }
}

extension Adyen.Capital.Path.GrantAccount {
    public func get() async throws(Adyen.Capital.Failure) -> Adyen.Capital.GrantAccount { try await self.contract.grantAccounts.get(id: self.id) }
}
