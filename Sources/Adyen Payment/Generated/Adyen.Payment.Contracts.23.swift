public import Adyen_Payment_Types

extension Adyen.Payment.Path {
    public struct Donate: Sendable {
        package let contract: AdyenPaymentContracts.API
    }
}

extension Adyen.Payment.Path {
    public var donate: Adyen.Payment.Path.Donate { .init(contract: contract) }
}

extension Adyen.Payment.Path.Donate {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(
        donationAccount: String,
        merchantAccount: String,
        modificationAmount: Adyen.Payment.Amount,
        originalReference: String? = nil,
        platformChargebackLogic: Adyen.Payment.PlatformChargebackLogic? = nil,
        reference: String? = nil
    ) async throws(Adyen.Payment.Failure) -> Adyen.Payment.ModificationResult {
        try await self.contract.donate(
            AdyenPaymentContracts.API.Donate.RequestValues.CallAsFunction(
                donationAccount: donationAccount,
                merchantAccount: merchantAccount,
                modificationAmount: modificationAmount,
                originalReference: originalReference,
                platformChargebackLogic: platformChargebackLogic,
                reference: reference
            )
        )
    }
}
