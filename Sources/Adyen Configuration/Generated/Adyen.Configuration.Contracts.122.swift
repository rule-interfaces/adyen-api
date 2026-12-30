public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct ScaDevice: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let deviceId: String
    }
}

extension Adyen.Configuration.Path {
    public func scaDevice(_ deviceId: String) -> Adyen.Configuration.Path.ScaDevice { .init(contract: contract, deviceId: deviceId) }
}

extension Adyen.Configuration.Path.ScaDevice {
    public func update(sdkOutput: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.FinishScaDeviceRegistrationResponse {
        try await self.contract.scaDevices.update(deviceId: self.deviceId, AdyenConfigurationContracts.API.ScaDevices.Request.Update(sdkOutput: sdkOutput))
    }

    public func delete() async throws(Adyen.Configuration.Failure) { try await self.contract.scaDevices.delete(deviceId: self.deviceId) }

    public func createScaAssociation(entities: [Adyen.Configuration.ScaEntity]) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.SubmitScaAssociationResponse {
        try await self.contract.scaDevices.createScaAssociation(deviceId: self.deviceId, AdyenConfigurationContracts.API.ScaDevices.Request.CreateScaAssociation(entities: entities))
    }
}
