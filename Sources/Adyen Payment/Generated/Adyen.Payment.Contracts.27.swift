public import Adyen_Payment_Types

extension Adyen.Payment.Path {
    public struct TechnicalCancel: Sendable {
        package let contract: AdyenPaymentContracts.API
    }
}

extension Adyen.Payment.Path {
    public var technicalCancel: Adyen.Payment.Path.TechnicalCancel { .init(contract: contract) }
}

extension Adyen.Payment.Path.TechnicalCancel {
    public func callAsFunction(
        merchantAccount: String,
        originalMerchantReference: String,
        additionalData: [String: String]? = nil,
        modificationAmount: Adyen.Payment.Amount? = nil,
        mpiData: Adyen.Payment.ThreeDSecureData? = nil,
        platformChargebackLogic: Adyen.Payment.PlatformChargebackLogic? = nil,
        reference: String? = nil,
        splits: [Adyen.Payment.Split]? = nil,
        tenderReference: String? = nil,
        uniqueTerminalId: String? = nil
    ) async throws(Adyen.Payment.Failure) -> Adyen.Payment.ModificationResult {
        try await self.contract.technicalCancel(
            AdyenPaymentContracts.API.TechnicalCancel.RequestValues.CallAsFunction(
                merchantAccount: merchantAccount,
                originalMerchantReference: originalMerchantReference,
                additionalData: additionalData,
                modificationAmount: modificationAmount,
                mpiData: mpiData,
                platformChargebackLogic: platformChargebackLogic,
                reference: reference,
                splits: splits,
                tenderReference: tenderReference,
                uniqueTerminalId: uniqueTerminalId
            )
        )
    }
}
