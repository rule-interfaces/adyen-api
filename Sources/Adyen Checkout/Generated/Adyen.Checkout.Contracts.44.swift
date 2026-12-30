public import Adyen_Checkout_Types

extension Adyen.Checkout.Path {
    public struct CalculateTax: Sendable {
        package let contract: AdyenCheckoutContracts.API
    }
}

extension Adyen.Checkout.Path {
    public var calculateTax: Adyen.Checkout.Path.CalculateTax { .init(contract: contract) }
}

extension Adyen.Checkout.Path.CalculateTax {
    public func callAsFunction(
        merchantAccount: String,
        taxCalculationContext: Adyen.Checkout.TaxCalculationContext,
        taxableAmount: Adyen.Checkout.TaxableAmount
    ) async throws(Adyen.Checkout.Failure) -> Adyen.Checkout.CalculateTaxResponse {
        try await self.contract.calculateTax(
            AdyenCheckoutContracts.API.CalculateTax.RequestValues.CallAsFunction(merchantAccount: merchantAccount, taxCalculationContext: taxCalculationContext, taxableAmount: taxableAmount)
        )
    }
}
