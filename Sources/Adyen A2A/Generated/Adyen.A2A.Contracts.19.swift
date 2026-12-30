public import Adyen_A2A_Types

extension Adyen.A2A.Path.Payments {
    public struct Confirm: Sendable {
        package let contract: AdyenA2AContracts.API
    }
}

extension Adyen.A2A.Path.Payments {
    public var confirm: Adyen.A2A.Path.Payments.Confirm { .init(contract: contract) }
}

extension Adyen.A2A.Path.Payments.Confirm {
    public func callAsFunction(balanceAccountId: String, token: String, wwwAuthenticate: String? = nil) async throws(Adyen.A2A.Failure) -> Adyen.A2A.ConfirmPaymentResponse {
        try await self.contract.payments.confirm(
            AdyenA2AContracts.API.Payments.Confirm.RequestValues.CallAsFunctionHeaders(wwwAuthenticate: wwwAuthenticate),
            AdyenA2AContracts.API.Payments.Confirm.RequestValues.CallAsFunction(balanceAccountId: balanceAccountId, token: token)
        )
    }
}
