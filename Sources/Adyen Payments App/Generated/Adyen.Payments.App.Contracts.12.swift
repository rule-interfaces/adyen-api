public import Adyen_Payments_App_Types

extension Adyen.Payments.App.Path.Merchant {
    public struct Store: Sendable {
        package let contract: AdyenPaymentsAppContracts.API
        package let merchantId: String
        package let storeId: String
    }
}

extension Adyen.Payments.App.Path.Merchant {
    public func store(_ storeId: String) -> Adyen.Payments.App.Path.Merchant.Store { .init(contract: contract, merchantId: merchantId, storeId: storeId) }
}

extension Adyen.Payments.App.Path.Merchant.Store {
    public func generatePaymentsAppBoardingToken(
        boardingRequestToken: String,
        subMerchantData: Adyen.Payments.App.SubMerchantData? = nil
    ) async throws(Adyen.Payments.App.Failure) -> Adyen.Payments.App.BoardingTokenResponse {
        try await self.contract.merchants.stores.generatePaymentsAppBoardingToken(
            merchantId: self.merchantId,
            storeId: self.storeId,
            AdyenPaymentsAppContracts.API.Merchants.Stores.Request.GeneratePaymentsAppBoardingToken(boardingRequestToken: boardingRequestToken, subMerchantData: subMerchantData)
        )
    }
}
