public import Adyen_Payment_Types

extension Adyen.Payment.Path {
    public struct VoidPendingRefund: Sendable {
        package let contract: AdyenPaymentContracts.API
    }
}

extension Adyen.Payment.Path {
    public var voidPendingRefund: Adyen.Payment.Path.VoidPendingRefund { .init(contract: contract) }
}

extension Adyen.Payment.Path.VoidPendingRefund {
    public func callAsFunction(
        merchantAccount: String,
        additionalData: [String: String]? = nil,
        modificationAmount: Adyen.Payment.Amount? = nil,
        mpiData: Adyen.Payment.ThreeDSecureData? = nil,
        originalMerchantReference: String? = nil,
        originalReference: String? = nil,
        platformChargebackLogic: Adyen.Payment.PlatformChargebackLogic? = nil,
        reference: String? = nil,
        splits: [Adyen.Payment.Split]? = nil,
        tenderReference: String? = nil,
        uniqueTerminalId: String? = nil
    ) async throws(Adyen.Payment.Failure) -> Adyen.Payment.ModificationResult {
        try await self.contract.voidPendingRefund(
            AdyenPaymentContracts.API.VoidPendingRefund.RequestValues.CallAsFunction(
                merchantAccount: merchantAccount,
                additionalData: additionalData,
                modificationAmount: modificationAmount,
                mpiData: mpiData,
                originalMerchantReference: originalMerchantReference,
                originalReference: originalReference,
                platformChargebackLogic: platformChargebackLogic,
                reference: reference,
                splits: splits,
                tenderReference: tenderReference,
                uniqueTerminalId: uniqueTerminalId
            )
        )
    }
}
