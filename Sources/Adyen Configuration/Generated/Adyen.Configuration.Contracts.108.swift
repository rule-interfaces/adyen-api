public import Adyen_Configuration_Types

extension Adyen.Configuration.Path.RegisteredDevice {
    public struct Associations: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let deviceId: String
    }
}

extension Adyen.Configuration.Path.RegisteredDevice {
    public var associations: Adyen.Configuration.Path.RegisteredDevice.Associations { .init(contract: contract, deviceId: deviceId) }
}

extension Adyen.Configuration.Path.RegisteredDevice.Associations {
    public func create(ids: [String]) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.AssociationInitiateResponse {
        try await self.contract.registeredDevices.associations.create(deviceId: self.deviceId, AdyenConfigurationContracts.API.RegisteredDevices.Associations.Request.Create(ids: ids))
    }

    public func update(
        ids: [String],
        strongCustomerAuthentication: Adyen.Configuration.AssociationDelegatedAuthenticationData
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.AssociationFinaliseResponse {
        try await self.contract.registeredDevices.associations.update(
            deviceId: self.deviceId,
            AdyenConfigurationContracts.API.RegisteredDevices.Associations.Request.Update(ids: ids, strongCustomerAuthentication: strongCustomerAuthentication)
        )
    }
}
