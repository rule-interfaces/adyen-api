import Adyen_Management_Contracts_1
public import Adyen_Management_Types

extension Adyen.Management.Path.Me {
    public struct AllowedOrigins: Sendable {
        package let contract: AdyenManagementContracts.API
    }
}

extension Adyen.Management.Path.Me {
    public var allowedOrigins: Adyen.Management.Path.Me.AllowedOrigins { .init(contract: contract) }
}

extension Adyen.Management.Path.Me.AllowedOrigins {
    public func list() async throws(Adyen.Management.Failure) -> Adyen.Management.AllowedOriginsResponse { try await self.contract.me.allowedOrigins.list() }

    public func create(domain: String, links: Adyen.Management.Links? = nil, id: String? = nil) async throws(Adyen.Management.Failure) -> Adyen.Management.AllowedOrigin {
        try await self.contract.me.allowedOrigins.create(AdyenManagementContracts1.Me.AllowedOrigins.Request.Create(domain: domain, links: links, id: id))
    }
}
