public import Adyen_Payout_Types

extension Adyen.Payout.Path {
    public struct DeclineThirdParty: Sendable {
        package let contract: AdyenPayoutContracts.API
    }
}

extension Adyen.Payout.Path {
    public var declineThirdParty: Adyen.Payout.Path.DeclineThirdParty { .init(contract: contract) }
}

extension Adyen.Payout.Path.DeclineThirdParty {
    public func callAsFunction(merchantAccount: String, originalReference: String, additionalData: [String: String]? = nil) async throws(Adyen.Payout.Failure) -> Adyen.Payout.ModifyResponse {
        try await self.contract.declineThirdParty(
            AdyenPayoutContracts.API.DeclineThirdParty.RequestValues.CallAsFunction(merchantAccount: merchantAccount, originalReference: originalReference, additionalData: additionalData)
        )
    }
}
