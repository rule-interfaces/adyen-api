public import Adyen_Capital_Types

extension Adyen.Capital.Path.Grant {
    public struct Disbursements: Sendable {
        package let contract: AdyenCapitalContracts.API
        package let grantId: String
    }
}

extension Adyen.Capital.Path.Grant {
    public var disbursements: Adyen.Capital.Path.Grant.Disbursements { .init(contract: contract, grantId: grantId) }
}

extension Adyen.Capital.Path.Grant.Disbursements {
    public func list() async throws(Adyen.Capital.Failure) -> Adyen.Capital.Disbursements { try await self.contract.grants.disbursements.list(grantId: self.grantId) }
}
