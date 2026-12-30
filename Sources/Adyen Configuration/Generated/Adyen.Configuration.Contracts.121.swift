public import Adyen_Configuration_Types

extension Adyen.Configuration.Path {
    public struct Mandate: Sendable {
        package let contract: AdyenConfigurationContracts.API
        package let mandateId: String
    }
}

extension Adyen.Configuration.Path {
    public func mandate(_ mandateId: String) -> Adyen.Configuration.Path.Mandate { .init(contract: contract, mandateId: mandateId) }
}

extension Adyen.Configuration.Path.Mandate {
    public func get() async throws(Adyen.Configuration.Failure) -> Adyen.Configuration.Mandate { try await self.contract.mandates.get(mandateId: self.mandateId) }

    public func update(paymentInstrumentId: String? = nil) async throws(Adyen.Configuration.Failure) {
        try await self.contract.mandates.update(mandateId: self.mandateId, AdyenConfigurationContracts.API.Mandates.Request.Update(paymentInstrumentId: paymentInstrumentId))
    }

    public func cancel() async throws(Adyen.Configuration.Failure) { try await self.contract.mandates.cancel(mandateId: self.mandateId) }
}
