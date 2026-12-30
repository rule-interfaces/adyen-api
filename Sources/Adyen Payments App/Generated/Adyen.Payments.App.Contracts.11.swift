public import Adyen_Payments_App_Types
public import JSON

extension Adyen.Payments.App.Path.Merchant {
    public struct PaymentsApp: Sendable {
        package let contract: AdyenPaymentsAppContracts.API
        package let merchantId: String
        package let installationId: String
    }
}

extension Adyen.Payments.App.Path.Merchant {
    public func paymentsApp(_ installationId: String) -> Adyen.Payments.App.Path.Merchant.PaymentsApp { .init(contract: contract, merchantId: merchantId, installationId: installationId) }
}

extension Adyen.Payments.App.Path.Merchant.PaymentsApp {
    public func revoke() async throws(Adyen.Payments.App.Failure) -> JSON { try await self.contract.merchants.paymentsApps.revoke(merchantId: self.merchantId, installationId: self.installationId) }
}
