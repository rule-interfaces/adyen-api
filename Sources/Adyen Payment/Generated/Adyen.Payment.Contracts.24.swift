public import Adyen_Payment_Types

extension Adyen.Payment.Path {
    public struct GetAuthenticationResult: Sendable {
        package let contract: AdyenPaymentContracts.API
    }
}

extension Adyen.Payment.Path {
    public var getAuthenticationResult: Adyen.Payment.Path.GetAuthenticationResult { .init(contract: contract) }
}

extension Adyen.Payment.Path.GetAuthenticationResult {
    public func callAsFunction(merchantAccount: String, pspReference: String) async throws(Adyen.Payment.Failure) -> Adyen.Payment.AuthenticationResultResponse {
        try await self.contract.getAuthenticationResult(AdyenPaymentContracts.API.GetAuthenticationResult.RequestValues.CallAsFunction(merchantAccount: merchantAccount, pspReference: pspReference))
    }
}
