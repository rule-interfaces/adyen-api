import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path {
    public struct Me: Sendable {
        package let contract: AdyenManagementContracts.API
    }
}

extension Adyen.Management.Path {
    public var me: Adyen.Management.Path.Me { .init(contract: contract) }
}

extension Adyen.Management.Path.Me {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.MeApiCredential { try await self.contract.me.get() }
}
