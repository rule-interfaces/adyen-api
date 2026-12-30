public import Adyen_Payment_Types

extension Adyen.Payment.Path {
    public struct Cancel: Sendable {
        package let contract: AdyenPaymentContracts.API
    }
}

extension Adyen.Payment.Path {
    public var cancel: Adyen.Payment.Path.Cancel { .init(contract: contract) }
}

extension Adyen.Payment.Path.Cancel {
    public func callAsFunction(
        merchantAccount: String,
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
        try await self.contract.cancel(
            AdyenPaymentContracts.API.Cancel.RequestValues.CallAsFunction(
                merchantAccount: merchantAccount,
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
