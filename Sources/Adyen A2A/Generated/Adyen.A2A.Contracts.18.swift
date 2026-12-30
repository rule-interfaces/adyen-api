public import Adyen_A2A_Types

extension Adyen.A2A.Path.Payments {
    public struct Cancel: Sendable {
        package let contract: AdyenA2AContracts.API
    }
}

extension Adyen.A2A.Path.Payments {
    public var cancel: Adyen.A2A.Path.Payments.Cancel { .init(contract: contract) }
}

extension Adyen.A2A.Path.Payments.Cancel {
    public func callAsFunction(token: String) async throws(Adyen.A2A.Failure) -> Adyen.A2A.CancelPaymentResponse {
        try await self.contract.payments.cancel(AdyenA2AContracts.API.Payments.Cancel.RequestValues.CallAsFunction(token: token))
    }
}
