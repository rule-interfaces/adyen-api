import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Me {
    public struct AllowedOrigin: Sendable {
        package let contract: AdyenManagementContracts.API
        package let originId: String
    }
}

extension Adyen.Management.Path.Me {
    public func allowedOrigin(_ originId: String) -> Adyen.Management.Path.Me.AllowedOrigin { .init(contract: contract, originId: originId) }
}

extension Adyen.Management.Path.Me.AllowedOrigin {
    public func get() async throws(Adyen.Management.Failure) -> Adyen.Management.AllowedOrigin { try await self.contract.me.allowedOrigins.get(originId: self.originId) }

    public func delete() async throws(Adyen.Management.Failure) { try await self.contract.me.allowedOrigins.delete(originId: self.originId) }
}
