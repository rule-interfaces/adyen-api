public import Adyen_Payments_App_Types

extension Adyen.Payments.App.Path.Merchant.Store {
    public struct PaymentsApps: Sendable {
        package let contract: AdyenPaymentsAppContracts.API
        package let merchantId: String
        package let storeId: String
    }
}

extension Adyen.Payments.App.Path.Merchant.Store {
    public var paymentsApps: Adyen.Payments.App.Path.Merchant.Store.PaymentsApps { .init(contract: contract, merchantId: merchantId, storeId: storeId) }
}

extension Adyen.Payments.App.Path.Merchant.Store.PaymentsApps {
    public func list(statuses: String? = nil, limit: Int32? = nil, offset: Int64? = nil) async throws(Adyen.Payments.App.Failure) -> Adyen.Payments.App.PaymentsAppResponse {
        try await self.contract.merchants.stores.paymentsApps.list(
            merchantId: self.merchantId,
            storeId: self.storeId,
            AdyenPaymentsAppContracts.API.Merchants.Stores.PaymentsApps.Request.ListQuery(statuses: statuses, limit: limit, offset: offset)
        )
    }
}
