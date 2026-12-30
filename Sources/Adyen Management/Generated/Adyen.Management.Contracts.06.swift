import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Me {
    public struct GenerateClientKey: Sendable {
        package let contract: AdyenManagementContracts.API
    }
}

extension Adyen.Management.Path.Me {
    public var generateClientKey: Adyen.Management.Path.Me.GenerateClientKey { .init(contract: contract) }
}

extension Adyen.Management.Path.Me.GenerateClientKey {
    public func callAsFunction() async throws(Adyen.Management.Failure) -> Adyen.Management.GenerateClientKeyResponse { try await self.contract.me.generateClientKey() }
}
