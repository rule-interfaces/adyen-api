public import Adyen_A2A_Types

extension Adyen.A2A.Path.Payments {
    public struct Details: Sendable {
        package let contract: AdyenA2AContracts.API
    }
}

extension Adyen.A2A.Path.Payments {
    public var details: Adyen.A2A.Path.Payments.Details { .init(contract: contract) }
}

extension Adyen.A2A.Path.Payments.Details {
    public func create(payload: String, source: AdyenA2AContracts.API.Payments.Details.Request.Create.Source) async throws(Adyen.A2A.Failure) -> Adyen.A2A.PaymentDetailsResponse {
        try await self.contract.payments.details.create(AdyenA2AContracts.API.Payments.Details.Request.Create(payload: payload, source: source))
    }
}
