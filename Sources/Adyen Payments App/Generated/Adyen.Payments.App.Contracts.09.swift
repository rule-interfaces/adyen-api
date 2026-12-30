public import Adyen_Payments_App_Types

extension Adyen.Payments.App.Path.Merchant {
    public struct PaymentsApps: Sendable {
        package let contract: AdyenPaymentsAppContracts.API
        package let merchantId: String
    }
}

extension Adyen.Payments.App.Path.Merchant {
    public var paymentsApps: Adyen.Payments.App.Path.Merchant.PaymentsApps { .init(contract: contract, merchantId: merchantId) }
}

extension Adyen.Payments.App.Path.Merchant.PaymentsApps {
    public func list(statuses: String? = nil, limit: Int32? = nil, offset: Int64? = nil) async throws(Adyen.Payments.App.Failure) -> Adyen.Payments.App.PaymentsAppResponse {
        try await self.contract.merchants.paymentsApps.list(
            merchantId: self.merchantId,
            AdyenPaymentsAppContracts.API.Merchants.PaymentsApps.Request.ListQuery(statuses: statuses, limit: limit, offset: offset)
        )
    }
}
