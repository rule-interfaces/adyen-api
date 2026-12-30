public import Adyen_Payment_Types

extension Adyen.Payment.Path {
    public struct CancelOrRefund: Sendable {
        package let contract: AdyenPaymentContracts.API
    }
}

extension Adyen.Payment.Path {
    public var cancelOrRefund: Adyen.Payment.Path.CancelOrRefund { .init(contract: contract) }
}

extension Adyen.Payment.Path.CancelOrRefund {
    public func callAsFunction(
        merchantAccount: String,
        originalReference: String,
        additionalData: [String: String]? = nil,
        mpiData: Adyen.Payment.ThreeDSecureData? = nil,
        originalMerchantReference: String? = nil,
        platformChargebackLogic: Adyen.Payment.PlatformChargebackLogic? = nil,
        reference: String? = nil,
        tenderReference: String? = nil,
        uniqueTerminalId: String? = nil
    ) async throws(Adyen.Payment.Failure) -> Adyen.Payment.ModificationResult {
        try await self.contract.cancelOrRefund(
            AdyenPaymentContracts.API.CancelOrRefund.RequestValues.CallAsFunction(
                merchantAccount: merchantAccount,
                originalReference: originalReference,
                additionalData: additionalData,
                mpiData: mpiData,
                originalMerchantReference: originalMerchantReference,
                platformChargebackLogic: platformChargebackLogic,
                reference: reference,
                tenderReference: tenderReference,
                uniqueTerminalId: uniqueTerminalId
            )
        )
    }
}
