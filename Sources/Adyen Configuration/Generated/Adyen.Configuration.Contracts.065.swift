public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct RegisteredDevices: Sendable {
        package let contract: AdyenConfigurationContracts.API
    }
}

extension Adyen.Configuration.Path {
    public var registeredDevices: Adyen.Configuration.Path.RegisteredDevices { .init(contract: contract) }
}

extension Adyen.Configuration.Path.RegisteredDevices {
    public func list(paymentInstrumentId: String, pageNumber: Int32? = nil, pageSize: Int32? = nil) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.SearchRegisteredDevicesResponse {
        try await self.contract.registeredDevices.list(
            AdyenConfigurationContracts.API.RegisteredDevices.Request.ListQuery(paymentInstrumentId: paymentInstrumentId, pageNumber: pageNumber, pageSize: pageSize)
        )
    }

    public func create(
        paymentInstrumentId: String,
        strongCustomerAuthentication: Adyen.Configuration.DelegatedAuthenticationData,
        name: String? = nil
    ) async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.RegisterSCAResponse {
        try await self.contract.registeredDevices.create(
            AdyenConfigurationContracts.API.RegisteredDevices.Request.Create(paymentInstrumentId: paymentInstrumentId, strongCustomerAuthentication: strongCustomerAuthentication, name: name)
        )
    }
}
