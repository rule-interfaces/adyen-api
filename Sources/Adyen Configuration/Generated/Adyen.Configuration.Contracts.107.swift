public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct RegisteredDevice: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let deviceId: String
    }
}

extension Adyen.Configuration.Path {
    public func registeredDevice(_ deviceId: String) -> Adyen.Configuration.Path.RegisteredDevice { .init(contract: contract, deviceId: deviceId) }
}

extension Adyen.Configuration.Path.RegisteredDevice {
    public func update(
        paymentInstrumentId: String,
        strongCustomerAuthentication: Adyen.Configuration.DelegatedAuthenticationData,
        name: String? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.RegisterSCAFinalResponse {
        try await self.contract.registeredDevices.update(
            deviceId: self.deviceId,
            AdyenConfigurationContracts.API.RegisteredDevices.Request.Update(paymentInstrumentId: paymentInstrumentId, strongCustomerAuthentication: strongCustomerAuthentication, name: name)
        )
    }

    public func delete(paymentInstrumentId: String) async throws(Adyen.Configuration.Failure) {
        try await self.contract.registeredDevices.delete(deviceId: self.deviceId, AdyenConfigurationContracts.API.RegisteredDevices.Request.DeleteQuery(paymentInstrumentId: paymentInstrumentId))
    }
}
