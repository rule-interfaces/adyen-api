public import Adyen_Payments_App_Types

extension Adyen.Payments.App.Path {
    public struct Merchant: Sendable {
        package let contract: AdyenPaymentsAppContracts.API
        package let merchantId: String
    }
}

extension Adyen.Payments.App.Path {
    public func merchant(_ merchantId: String) -> Adyen.Payments.App.Path.Merchant { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Payments.App.Path.Merchant {
    public func generatePaymentsAppBoardingToken(
        boardingRequestToken: String,
        subMerchantData: Adyen.Payments.App.SubMerchantData? = nil
    ) async throws(Adyen.Payments.App.Failure) -> Adyen.Payments.App.BoardingTokenResponse {
        try await self.contract.merchants.generatePaymentsAppBoardingToken(
            merchantId: self.merchantId,
            AdyenPaymentsAppContracts.API.Merchants.Request.GeneratePaymentsAppBoardingToken(boardingRequestToken: boardingRequestToken, subMerchantData: subMerchantData)
        )
    }
}
