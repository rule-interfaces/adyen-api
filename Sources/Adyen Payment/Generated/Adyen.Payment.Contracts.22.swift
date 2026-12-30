public import Adyen_Payment_Types

extension Adyen.Payment.Path {
    public struct Capture: Sendable {
        package let contract: AdyenPaymentContracts.API
    }
}

extension Adyen.Payment.Path {
    public var capture: Adyen.Payment.Path.Capture { .init(contract: contract) }
}

extension Adyen.Payment.Path.Capture {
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
        try await self.contract.capture(
            AdyenPaymentContracts.API.Capture.RequestValues.CallAsFunction(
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
