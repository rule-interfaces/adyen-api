public import Adyen_Payout_Types

extension Adyen.Payout.Path {
    public struct ConfirmThirdParty: Sendable {
        package let contract: AdyenPayoutContracts.API
    }
}

extension Adyen.Payout.Path {
    public var confirmThirdParty: Adyen.Payout.Path.ConfirmThirdParty { .init(contract: contract) }
}

extension Adyen.Payout.Path.ConfirmThirdParty {
    public func callAsFunction(merchantAccount: String, originalReference: String, additionalData: [String: String]? = nil) async throws(Adyen.Payout.Failure) -> Adyen.Payout.ModifyResponse {
        try await self.contract.confirmThirdParty(
            AdyenPayoutContracts.API.ConfirmThirdParty.RequestValues.CallAsFunction(merchantAccount: merchantAccount, originalReference: originalReference, additionalData: additionalData)
        )
    }
}
