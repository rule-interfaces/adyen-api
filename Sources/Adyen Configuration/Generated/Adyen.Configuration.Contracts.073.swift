public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct ScaDevices: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var scaDevices: Adyen.Configuration.Path.ScaDevices { .init(contract: contract) }
}

extension Adyen.Configuration.Path.ScaDevices {
    public func create(name: String, sdkOutput: String) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.BeginScaDeviceRegistrationResponse {
        try await self.contract.scaDevices.create(AdyenConfigurationContracts.API.ScaDevices.Request.Create(name: name, sdkOutput: sdkOutput))
    }
}
