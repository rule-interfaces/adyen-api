public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct ScaAssociations: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var scaAssociations: Adyen.Configuration.Path.ScaAssociations { .init(contract: contract) }
}

extension Adyen.Configuration.Path.ScaAssociations {
    public func list(
        entityType: AdyenConfigurationContracts.API.ScaAssociations.Request.ListQuery.EntityType,
        entityId: String,
        pageSize: Int32,
        pageNumber: Int32
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.ListAssociationsResponse {
        try await self.contract.scaAssociations.list(
            AdyenConfigurationContracts.API.ScaAssociations.Request.ListQuery(entityType: entityType, entityId: entityId, pageSize: pageSize, pageNumber: pageNumber)
        )
    }

    public func update(
        entityId: String,
        entityType: AdyenConfigurationContracts.API.ScaAssociations.Request.Update.EntityType,
        scaDeviceIds: [String],
        status: AdyenConfigurationContracts.API.ScaAssociations.Request.Update.Status,
        wwwAuthenticate: String
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.ApproveAssociationResponse {
        try await self.contract.scaAssociations.update(
            AdyenConfigurationContracts.API.ScaAssociations.Request.UpdateHeaders(wwwAuthenticate: wwwAuthenticate),
            AdyenConfigurationContracts.API.ScaAssociations.Request.Update(entityId: entityId, entityType: entityType, scaDeviceIds: scaDeviceIds, status: status)
        )
    }

    public func delete(
        entityId: String,
        entityType: AdyenConfigurationContracts.API.ScaAssociations.Request.Delete.EntityType,
        scaDeviceIds: [String],
        wwwAuthenticate: String
    ) async throws(Adyen.Configuration.Failure) {
        try await self.contract.scaAssociations.delete(
            AdyenConfigurationContracts.API.ScaAssociations.Request.DeleteHeaders(wwwAuthenticate: wwwAuthenticate),
            AdyenConfigurationContracts.API.ScaAssociations.Request.Delete(entityId: entityId, entityType: entityType, scaDeviceIds: scaDeviceIds)
        )
    }
}
