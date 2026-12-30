public import Adyen_Payment_Types

extension Adyen.Payment.Path {
    public struct Refund: Sendable {
        package let contract: AdyenPaymentContracts.API
    }
}

extension Adyen.Payment.Path {
    public var refund: Adyen.Payment.Path.Refund { .init(contract: contract) }
}

extension Adyen.Payment.Path.Refund {
    public func callAsFunction(
        merchantAccount: String,
        modificationAmount: Adyen.Payment.Amount,
        originalReference: String,
        additionalData: [String: String]? = nil,
        mpiData: Adyen.Payment.ThreeDSecureData? = nil,
        originalMerchantReference: String? = nil,
        platformChargebackLogic: Adyen.Payment.PlatformChargebackLogic? = nil,
        reference: String? = nil,
        splits: [Adyen.Payment.Split]? = nil,
        tenderReference: String? = nil,
        uniqueTerminalId: String? = nil
    ) async throws(Adyen.Payment.Failure) -> Adyen.Payment.ModificationResult {
        try await self.contract.refund(
            AdyenPaymentContracts.API.Refund.RequestValues.CallAsFunction(
                merchantAccount: merchantAccount,
                modificationAmount: modificationAmount,
                originalReference: originalReference,
                additionalData: additionalData,
                mpiData: mpiData,
                originalMerchantReference: originalMerchantReference,
                platformChargebackLogic: platformChargebackLogic,
                reference: reference,
                splits: splits,
                tenderReference: tenderReference,
                uniqueTerminalId: uniqueTerminalId
            )
        )
    }
}
